import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce/constants/appColors.dart';
import 'package:new_ecommerce/constants/appConstants.dart';
import 'package:new_ecommerce/models/vendor.dart';
import 'package:new_ecommerce/views/navigation.dart';
import 'package:new_ecommerce/views/shop_detail.dart';
import 'package:new_ecommerce/views/vendor_details.dart';
import 'package:new_ecommerce/widgets/vendor.dart';


final myAppColors = AppColors();

class FoodPage extends StatefulWidget {
  const FoodPage({super.key});

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  String selectedCategory = 'All';
  int shops = 0;
  final List<String> categories = [
    'All',
    'Fast Food',
    'Pharmacy',
    'Electronics',
    'Bakery'
  ];

 Future<List<VendorData>> fetchVendors() async {
  final snapshot =
      await fireStore.collection('shops').get();
      logger.d(snapshot.docs.length);
      
  return snapshot.docs.map((doc) {
    return VendorData.fromFirestore(doc.id, doc.data());
  }).toList();  
}

  @override
  void initState() {
    super.initState();

      FirebaseFirestore.instance
      .collection('shops')
      .get()
      .then((snapshot) {
        setState(() {
        shops = snapshot.docs.length;
      });
      })
      .catchError((e) {
        logger.e('Firestore test failed: $e');
      });
      
    fetchVendors().then((vendors) {
    }).catchError((error) {
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: _buildSearchBar(),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: _buildCategoryFilter(),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: _buildStatsSection(),
            ),
          ),

          SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 70),
          sliver: FutureBuilder<List<VendorData>>(
            future: fetchVendors(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SliverToBoxAdapter(
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (snapshot.hasError) {
                return SliverToBoxAdapter(
                  child: Center(child: Text('Error loading vendors')),
                );
              }

              final vendors = snapshot.data ?? [];
              logger.d(vendors);

              if (vendors.isEmpty) {
                return const SliverToBoxAdapter(
                  child: Center(child: Text('No vendors available')),
                );
              }

              return SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.70,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Hero(
                    tag: 'vendor_$index',
                    child: VendorCard(
                      vendorData: vendors[index],
                      onTap: () {
                        NavigationUtil.navigateToPage(
                          context,
                           ShopDetailsPage(
                            vendorData: vendors[index],
                            shopName: vendors[index].brandName,
                            shopImage: vendors[index].coverUrl,
                            location: vendors[index].location,
                            phone: vendors[index].phoneNumber,
                            deliveryInfo: vendors[index].description,
                            workingHours: {'Mon-Sat': '8:00 AM - 10:00 PM', 'Sun': '9:00 AM - 8:00 PM'},
                            rating: vendors[index].onboardingComplete ? 4.5 : 0.0,
                            reviewCount: 120,
                            description: vendors[index].description,
                          ),
                        );
                      },
                    ),
                  );
                },
                childCount: vendors.length,
              ),
            );
  })),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: myAppColors.primaryColor.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search for restaurants...',
          hintStyle: GoogleFonts.figtree(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[400],
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: myAppColors.primaryColor,
            size: 22,
          ),
          suffixIcon: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  myAppColors.primaryColor,
                  myAppColors.secondaryColor,
                ],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.tune_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 45,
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
                      vertical: 10,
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

  Widget _buildStatsSection() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  myAppColors.primaryColor.withOpacity(0.15),
                  myAppColors.primaryColor.withOpacity(0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: myAppColors.primaryColor.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.store,
                  color: myAppColors.primaryColor,
                  size: 24,
                ),
                const SizedBox(height: 8),
                Text(
                  '$shops',
                  style: GoogleFonts.figtree(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey[800],
                  ),
                ),
                Text(
                  'Shops',
                  style: GoogleFonts.figtree(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  myAppColors.secondaryColor.withOpacity(0.12),
                  myAppColors.secondaryColor.withOpacity(0.04),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: myAppColors.secondaryColor.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.delivery_dining_rounded,
                  color: myAppColors.secondaryColor,
                  size: 24,
                ),
                const SizedBox(height: 8),
                Text(
                  '15 min',
                  style: GoogleFonts.figtree(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey[800],
                  ),
                ),
                Text(
                  'Avg. Delivery',
                  style: GoogleFonts.figtree(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
