import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce/constants/appColors.dart';
import 'package:new_ecommerce/views/hotelDetails.dart';
import 'package:new_ecommerce/views/navigation.dart';
import 'package:new_ecommerce/widgets/hotelcard.dart';

class HotelBookingPage extends StatefulWidget {
  const HotelBookingPage({super.key});

  @override
  State<HotelBookingPage> createState() => _HotelBookingPageState();
}

class _HotelBookingPageState extends State<HotelBookingPage> {
  String selectedFilter = 'All';
  final List<String> filters = ['All', 'Featured', 'Budget', 'Luxury'];

  @override
  Widget build(BuildContext context) {
    final myAppColors = AppColors();
    
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          // App Bar with Search
          SliverAppBar(
            expandedHeight: 180,
            floating: false,
            automaticallyImplyLeading: false,
            pinned: true,
            backgroundColor: myAppColors.primaryColor,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      myAppColors.primaryColor,
                      myAppColors.secondaryColor,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Find Your Perfect',
                          style: GoogleFonts.figtree(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Hotel Stay',
                          style: GoogleFonts.figtree(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // Search Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search hotels, destinations...',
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
                      horizontal: 20,
                      vertical: 16,
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // Filter Chips
          SliverToBoxAdapter(
            child: Container(
              height: 50,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: filters.length,
                itemBuilder: (context, index) {
                  final isSelected = selectedFilter == filters[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            selectedFilter = filters[index];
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
                                  : Colors.grey[300]!,
                              width: 1,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: myAppColors.primaryColor
                                          .withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ]
                                : [],
                          ),
                          child: Center(
                            child: Text(
                              filters[index],
                              style: GoogleFonts.figtree(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: isSelected
                                    ? Colors.white
                                    : Colors.grey[700],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          
          // Section Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Popular Hotels',
                        style: GoogleFonts.figtree(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.grey[800],
                        ),
                      ),
                      Text(
                        '${_getSampleHotels().length} hotels available',
                        style: GoogleFonts.figtree(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: myAppColors.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.sort_rounded,
                          size: 16,
                          color: myAppColors.primaryColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Sort',
                          style: GoogleFonts.figtree(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: myAppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Hotels List
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final hotel = _getSampleHotels()[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: HotelCard(
                      hotelName: hotel['name'] as String,
                      location: hotel['location'] as String,
                      imageUrl: hotel['image'] as String,
                      rating: hotel['rating'] as double,
                      reviewCount: hotel['reviews'] as int,
                      pricePerNight: hotel['price'] as double,
                      amenities: hotel['amenities'] as List<String>,
                      isFeatured: hotel['featured'] as bool,
                      onTap: () {
                        NavigationUtil.navigateToPage(
                          context,
                          HotelDetailPage(
                            hotelName: hotel['name'] as String,
                            location: hotel['location'] as String,
                            imageUrls: [hotel['image'] as String],
                            rating: hotel['rating'] as double,
                            reviewCount: hotel['reviews'] as int,
                            pricePerNight: hotel['price'] as double,
                            amenities: hotel['amenities'] as List<String>,
                            description: 'Experience luxury and comfort at ${hotel['name']}, located in the heart of ${hotel['location']}. Enjoy top-notch amenities and exceptional service during your stay.',
                          ),
                        );
                      },
                    ),
                  );
                },
                childCount: _getSampleHotels().length,
              ),
            ),
          ),
          
          // Bottom Padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 20),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getSampleHotels() {
    return [
      {
        'name': 'Samico Hotel',
        'location': 'Agona Nkwanta, Western',
        'image': 'assets/samico_hotel.jpg',
        'rating': 4.8,
        'reviews': 256,
        'price': 150.0,
        'amenities': ['WiFi', 'Pool', 'Spa'],
        'featured': true,
      },
      {
        'name': 'La Bonita Hotel',
        'location': 'Agona Nkwanta, Western', 
        'image': 'assets/labonita.jpeg',
        'rating': 4.7,
        'reviews': 189,
        'price': 120.0,
        'amenities': ['Beach', 'Restaurant', 'Bar'],
        'featured': false,
      },
      {
        'name': 'Mountain View Lodge',
        'location': 'Kumasi, Ashanti Region',
        'image': 'assets/myself.jpg',
        'rating': 4.6,
        'reviews': 143,
        'price': 95.0,
        'amenities': ['Parking', 'Gym', 'WiFi'],
        'featured': false,
      },
      {
        'name': 'Royal Palace Hotel',
        'location': 'Accra, Greater Accra',
        'image': 'assets/myself.jpg',
        'rating': 4.9,
        'reviews': 312,
        'price': 200.0,
        'amenities': ['Spa', 'Pool', 'Restaurant'],
        'featured': true,
      },
      {
        'name': 'Budget Inn Express',
        'location': 'Takoradi, Western Region',
        'image': 'assets/myself.jpg',
        'rating': 4.3,
        'reviews': 87,
        'price': 60.0,
        'amenities': ['WiFi', 'Parking', 'AC'],
        'featured': false,
      },
    ];
  }
}