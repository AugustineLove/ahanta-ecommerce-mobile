import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce/constants/appColors.dart';
import 'package:new_ecommerce/constants/appConstants.dart';
import 'package:new_ecommerce/models/driver.dart';
import 'package:new_ecommerce/models/vendor.dart';
import 'package:new_ecommerce/views/book_ride.dart';
import 'package:new_ecommerce/views/food.dart';
import 'package:new_ecommerce/views/navigation.dart';
import 'package:new_ecommerce/views/purchase_history.dart';
import 'package:new_ecommerce/widgets/transportCard.dart';
import 'package:new_ecommerce/widgets/vendor.dart';

class HisensePage extends StatefulWidget {
  const HisensePage({super.key});

  @override
  State<HisensePage> createState() => _HisensePageState();
}

class _HisensePageState extends State<HisensePage> {
  int drivers = 0;
  String selectedCategory = 'All';
  final List<String> categories = [
    'All',
    'Keke',
    'Taxi',
    'Bike',
    'Van',
    'Kia',
    'Truck'
  ];
  late Future<List<DriverData>> driversFuture;

  Future<List<DriverData>> fetchDrivers() async {
    final snapshot = await fireStore.collection('drivers').get();
    logger.d(snapshot.docs.length);
      
    return snapshot.docs.map((doc) {
      logger.d('Document data: ${doc.data()}');
      return DriverData.fromFirestore(doc.id, doc.data());
    }).toList();  
  }

  String getVehicleImagePath(DriverData driver) {
    return 'vehicles/${driver.vehicleType}_${driver.vehicleColor}.jpg';
  }

  Future<void> _refreshDrivers() async {
  setState(() {
    driversFuture = fetchDrivers();
  });
}


  @override
  void initState() {
    super.initState();
     driversFuture = fetchDrivers();
    FirebaseFirestore.instance
        .collection('drivers')
        .get()
        .then((snapshot) {
      setState(() {
        drivers = snapshot.docs.length;
      });
    }).catchError((e) {
      logger.e('Firestore test failed: $e');
    });
      
    fetchDrivers().then((vendors) {
      logger.d('Fetched ${vendors.length} vendors');
    }).catchError((error) {
      logger.d(error);
      logger.e('Error fetching drivers: $error');
    });
  }

  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final isSelected = selectedCategory == categories[index];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    setState(() {
                      selectedCategory = categories[index];
                    });
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? LinearGradient(
                              colors: [
                                myAppColors.primaryColor,
                                myAppColors.secondaryColor,
                              ],
                            )
                          : null,
                      color: isSelected ? null : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? Colors.transparent
                            : Colors.grey.shade200,
                        width: 1.5,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: myAppColors.primaryColor.withOpacity(0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : null,
                    ),
                    child: Text(
                      categories[index],
                      style: GoogleFonts.figtree(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : Colors.grey[700],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final myAppColors = AppColors();
    // Calculate responsive cross axis count
    int crossAxisCount = 2;
    if (size.width > 600) {
      crossAxisCount = 3;
    }
    if (size.width > 900) {
      crossAxisCount = 4;
    }

    // Calculate responsive aspect ratio
    double aspectRatio = 0.68;
    if (size.width < 360) {
      aspectRatio = 0.62; // Taller cards for very small screens
    }

    return RefreshIndicator(
      color: myAppColors.primaryColor,
      onRefresh: _refreshDrivers,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 16, 0, 8),
                child: _buildCategoryFilter(),
              ),
            ),
      
            SliverPadding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.02,
                vertical: 8,
              ),
              sliver: FutureBuilder<List<DriverData>>(
                future: fetchDrivers(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(40.0),
                          child: CircularProgressIndicator(color: myAppColors.primaryColor,),
                        ),
                      ),
                    );
                  }
      
                  if (snapshot.hasError) {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Text(
                            'Error loading drivers',
                            style: GoogleFonts.figtree(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                      ),
                    );
                  }
      
                  final drivers = snapshot.data ?? [];
                     final filteredDrivers = selectedCategory.toLowerCase() == 'all'
                    ? drivers
                    : drivers.where((driver) {
                        return driver.vehicleType
                            .toLowerCase()
                            .contains(selectedCategory.toLowerCase());
                      }).toList();
                      if (filteredDrivers.isEmpty) {
                        return SliverToBoxAdapter(
                          child: Center(
                            child: Text('No drivers for $selectedCategory'),
                          ),
                        );
                      }
                  logger.d(drivers);
      
                  if (filteredDrivers.isEmpty) {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(40.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.local_taxi_rounded,
                                size: 64,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No drivers available',
                                style: GoogleFonts.figtree(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
      
                  return SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 0,
                      crossAxisSpacing: 0,
                      childAspectRatio: aspectRatio,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return Hero(
                          tag: 'driver_${filteredDrivers[index].fullName}_$index',
                          child: TransportCard(
                            onTap: () {
                              NavigationUtil.navigateToPage(
                                context,
                                RideDetailPage(driverData: filteredDrivers[index]),
                              );
                            },
                            driverData: filteredDrivers[index],
                          ),
                        );
                      },
                      childCount: filteredDrivers.length,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}