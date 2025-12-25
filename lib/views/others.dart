import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce/constants/appColors.dart';
import 'package:new_ecommerce/widgets/workerscard.dart';

class OthersPage extends StatelessWidget {
  const OthersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final myAppColors = AppColors();
    
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          // App Bar
          
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    myAppColors.primaryColor.withOpacity(0.1),
                    myAppColors.accentColor.withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: myAppColors.primaryColor.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: myAppColors.primaryColor.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.people_rounded,
                      color: myAppColors.primaryColor,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Meet experts in various fields',
                          style: GoogleFonts.figtree(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Connect with our talented professionals',
                          style: GoogleFonts.figtree(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Workers List
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final workers = [
                    {
                      'name': 'Elijah Darkeh Agbedam',
                      'description': 'Software Developer',
                      'profile': 'assets/myself.jpg',
                      'rating': 4.8,
                      'specialty': 'Flutter Expert',
                      'verified': true,
                    },
                    {
                      'name': 'Sarah Johnson',
                      'description': 'UI/UX Designer',
                      'profile': 'assets/myself.jpg',
                      'rating': 4.9,
                      'specialty': 'Design Lead',
                      'verified': true,
                    },
                    {
                      'name': 'Michael Chen',
                      'description': 'Backend Engineer',
                      'profile': 'assets/myself.jpg',
                      'rating': 4.7,
                      'specialty': 'API Specialist',
                      'verified': false,
                    },
                  ];
                  
                  final worker = workers[index % workers.length];
                  
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: WorkersCard(
                      name: worker['name'] as String,
                      description: worker['description'] as String,
                      profile: worker['profile'] as String,
                      rating: worker['rating'] as double,
                      specialty: worker['specialty'] as String,
                      isVerified: worker['verified'] as bool,
                    ),
                  );
                },
                childCount: 10,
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
}