import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce/constants/appColors.dart';
import 'package:new_ecommerce/constants/appConstants.dart';
import 'package:new_ecommerce/providers/auth_provider.dart';
import 'package:new_ecommerce/views/food.dart';
import 'package:new_ecommerce/views/trip_page.dart';
import 'package:new_ecommerce/views/hotel_page.dart';
import 'package:new_ecommerce/views/login.dart';
import 'package:new_ecommerce/views/others.dart';
import 'package:new_ecommerce/views/purchase_history.dart';
import 'package:provider/provider.dart';

final myAppColors = AppColors();

class MainPageWithFloatingNav extends StatefulWidget {
  const MainPageWithFloatingNav({super.key});

  @override
  State<MainPageWithFloatingNav> createState() => _MainPageWithFloatingNavState();
}

class _MainPageWithFloatingNavState extends State<MainPageWithFloatingNav>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  final List<Widget> _pages = [
    const FoodPage(),
    const HisensePage(),
    const HotelBookingPage(),
    const OthersPage(),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (_currentIndex != index) {
      _animationController.forward().then((_) {
        setState(() {
          _currentIndex = index;
        });
        _animationController.reverse();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      extendBody: true,
      appBar: _buildAppBar(),
      drawer: _buildDrawer(),
      body: Stack(
        children: [
          ScaleTransition(
            scale: _scaleAnimation,
            child: IndexedStack(
              index: _currentIndex,
              children: _pages,
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
            child: _buildFloatingNavBar(),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    final auth = context.watch<AuthProvider>();
    final displayName =auth.user?.displayName ?? ' Guest';
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      leading: Builder(
        builder: (context) => IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  myAppColors.primaryColor.withOpacity(0.15),
                  myAppColors.primaryColor.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.menu_rounded, color: Colors.grey[800]),
          ),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: Column(
        children: [
          Text(
            'Hello $displayName',
            style: GoogleFonts.figtree(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.grey[800],
            ),
          ),
          Text(
            'What would you like today?',
            style: GoogleFonts.figtree(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Stack(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      myAppColors.secondaryColor,
                      myAppColors.accentColor,
                    ],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: myAppColors.secondaryColor.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    displayName.substring(0, 2).toUpperCase(),
                    style: GoogleFonts.figtree(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.green[400],
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingNavBar() {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: myAppColors.primaryColor.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 10),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              icon: Icons.store,
              label: 'Shops',
              index: 0,
            ),
            _buildNavItem(
              icon: Icons.motorcycle,
              label: 'Trip',
              index: 1,
            ),
            _buildNavItem(
              icon: Icons.hotel,
              label: 'Hotels',
              index: 2,
            ),
            _buildNavItem(
              icon: Icons.category_rounded,
              label: 'Other',
              index: 3,
            ),
            
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = _currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => _onItemTapped(index),
        child: Container(
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                padding: EdgeInsets.all(isSelected ? 12 : 8),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? LinearGradient(
                          colors: [
                            myAppColors.primaryColor,
                            myAppColors.secondaryColor,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: isSelected ? null : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: myAppColors.primaryColor.withOpacity(0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
                child: Icon(
                  icon,
                  color: isSelected ? Colors.white : Colors.grey[400],
                  size: isSelected ? 26 : 24,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: GoogleFonts.figtree(
                  fontSize: isSelected ? 12 : 11,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  color: isSelected ? myAppColors.primaryColor : Colors.grey[500],
                ),
                child: Text(label),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              children: [
                _buildDrawerHeader(),
                const SizedBox(height: 32),
                _buildDrawerMenuItems(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerHeader() {
    final auth = context.watch<AuthProvider>();
    logger.d("Building drawer header for user: ${auth.user?.displayName}-${auth.user?.displayName?.split(' ').length}");
    final firstName = auth.user?.displayName?.split(' ').first ?? 'N   ';
    final noOfnames = auth.user?.displayName?.split(' ').length;
    final lastName = noOfnames != null && noOfnames > 1
        ? auth.user!.displayName!.split(' ').sublist(1).join(' ')
        : '/  ';
    final surName = noOfnames != null && noOfnames > 2
        ? auth.user!.displayName!.split(' ').last
        : 'A  ';
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                myAppColors.primaryColor.withOpacity(0.3),
                myAppColors.secondaryColor.withOpacity(0.3),
              ],
            ),
          ),
          child: Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: Colors.white, width: 4),
            ),
            // child: ClipRRect(
            //   borderRadius: BorderRadius.circular(100),
            //   child: Image.asset(
            //     'assets/degraft.png',
            //     fit: BoxFit.cover,
            //     errorBuilder: (context, error, stackTrace) {
            //       return Container(
            //         color: Colors.grey[200],
            //         child: Icon(
            //           Icons.person_rounded,
            //           size: 50,
            //           color: myAppColors.primaryColor,
            //         ),
            //       );
            //     },
            //   ),
            // ),
            child: Center(child: Text("${firstName.substring(0, 1)}${lastName.substring(0, 1)}${surName.substring(0, 1)}", 
            style: GoogleFonts.figtree(fontSize: 28, fontWeight: FontWeight.w700, color: myAppColors.primaryColor),),)
          ),
        ),
        const SizedBox(height: 16),
        Text(
          auth.user?.displayName ?? 'Guest',
          style: GoogleFonts.figtree(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          auth.user?.email ?? 'Sign in to your account',
          style: GoogleFonts.figtree(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildDrawerMenuItems() {
    final auth = context.watch<AuthProvider>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _buildDrawerItem(
            onTap: () {
              
            },
            icon: Icons.person_rounded,
            title: 'My Profile',
            gradient: [
              myAppColors.primaryColor.withOpacity(0.15),
              myAppColors.primaryColor.withOpacity(0.05),
            ],
            iconColor: myAppColors.primaryColor,
          ),
          _buildDrawerItem(
            onTap: () {
              
            },
            icon: Icons.favorite_rounded,
            title: 'Favorites',
            gradient: [
              myAppColors.secondaryColor.withOpacity(0.12),
              myAppColors.secondaryColor.withOpacity(0.04),
            ],
            iconColor: myAppColors.secondaryColor,
          ),
          _buildDrawerItem(
            onTap: () {
              
            },
            icon: Icons.notifications_rounded,
            title: 'Notifications',
            gradient: [
              myAppColors.accentColor.withOpacity(0.12),
              myAppColors.accentColor.withOpacity(0.04),
            ],
            iconColor: myAppColors.accentColor,
          ),
          _buildDrawerItem(
            onTap: () {
              
            },
            icon: Icons.payment_rounded,
            title: 'Payment Methods',
            gradient: [
              myAppColors.primaryColor.withOpacity(0.15),
              myAppColors.primaryColor.withOpacity(0.05),
            ],
            iconColor: myAppColors.primaryColor,
          ),
          _buildDrawerItem(
            onTap: () {
              
            },
            icon: Icons.help_rounded,
            title: 'Help & Support',
            gradient: [
              myAppColors.secondaryColor.withOpacity(0.12),
              myAppColors.secondaryColor.withOpacity(0.04),
            ],
            iconColor: myAppColors.secondaryColor,
          ),
          _buildDrawerItem(
            onTap: () {
              
            },
            icon: Icons.settings_rounded,
            title: 'Settings',
            gradient: [
              myAppColors.accentColor.withOpacity(0.12),
              myAppColors.accentColor.withOpacity(0.04),
            ],
            iconColor: myAppColors.accentColor,
          ),
          const SizedBox(height: 16),
          _buildDrawerItem(
            onTap: () {
              auth.signOut(context);
              Navigator.of(context).pushReplacement(CupertinoPageRoute(builder: (_) => const LoginPage()));
            },
            icon: Icons.logout_rounded,
            title: 'Log Out',
            gradient: [
              Colors.red.withOpacity(0.12),
              Colors.red.withOpacity(0.04),
            ],
            iconColor: Colors.red[400]!,
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required List<Color> gradient,
    required Color iconColor,
    required GestureTapCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: gradient[0].withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: iconColor.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.figtree(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Colors.grey[400],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}