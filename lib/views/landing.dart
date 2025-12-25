import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce/constants/appColors.dart';
import 'package:new_ecommerce/views/food.dart';
import 'package:new_ecommerce/views/trip_page.dart';
import 'package:new_ecommerce/views/navigation.dart';
import 'package:new_ecommerce/views/others.dart';
import 'package:new_ecommerce/views/purchase_history.dart';

class LandingPage extends StatefulWidget {
  final String userName;
  const LandingPage({super.key, required this.userName});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  final myAppColors = AppColors();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
   
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        drawer: _buildModernDrawer(context),
        appBar: _buildModernAppBar(context),
        body: const TabBarView(
          children: [FoodPage(), HisensePage(), OthersPage()],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildModernAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.grey[800]),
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
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.menu_rounded, color: Colors.grey[800]),
          ),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            Text(
              'Hello ${widget.userName}',
              style: GoogleFonts.figtree(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.grey[800],
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Welcome back!',
              style: GoogleFonts.figtree(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  myAppColors.secondaryColor,
                  myAppColors.accentColor,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: myAppColors.secondaryColor.withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Text(
                "AL",
                style: GoogleFonts.figtree(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        )
      ],
      backgroundColor: Colors.white,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TabBar(
            indicatorColor: myAppColors.primaryColor,
            indicatorWeight: 3,
            indicatorSize: TabBarIndicatorSize.label,
            labelColor: myAppColors.primaryColor,
            unselectedLabelColor: Colors.grey[500],
            labelStyle: GoogleFonts.figtree(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
            unselectedLabelStyle: GoogleFonts.figtree(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            tabs: const [
              Tab(text: "FOOD"),
              Tab(text: "HISENSE"),
              Tab(text: "OTHER"),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildModernDrawer(BuildContext context) {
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
                _buildDrawerMenuItems(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerHeader() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            // gradient: LinearGradient(
            //   colors: [
            //     myAppColors.primaryColor.withOpacity(0.3),
            //     myAppColors.secondaryColor.withOpacity(0.3),
            //   ],
            // ),
          ),
          child: Container(
            height: 120,
            width: 120,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.asset(
                'assets/degraft.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          "Augustine Love Stephens",
          style: GoogleFonts.figtree(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "augustinelovestephens@gmail.com",
          style: GoogleFonts.figtree(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildDrawerMenuItems(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _buildDrawerItem(
            icon: Icons.shopping_bag_rounded,
            title: "Purchase History",
            gradient: [
              myAppColors.primaryColor.withOpacity(0.15),
              myAppColors.primaryColor.withOpacity(0.05),
            ],
            iconColor: myAppColors.primaryColor,
            onTap: () {
              Navigator.pop(context);
              NavigationUtil.navigateToPage(context, const PurchaseHistory());
            },
          ),
          _buildDrawerItem(
            icon: Icons.help_rounded,
            title: "Help and support",
            gradient: [
              myAppColors.secondaryColor.withOpacity(0.12),
              myAppColors.secondaryColor.withOpacity(0.04),
            ],
            iconColor: myAppColors.secondaryColor,
            onTap: () {},
          ),
          _buildDrawerItem(
            icon: Icons.settings_rounded,
            title: "Settings",
            gradient: [
              myAppColors.primaryColor.withOpacity(0.15),
              myAppColors.primaryColor.withOpacity(0.05),
            ],
            iconColor: myAppColors.primaryColor,
            onTap: () {},
          ),
          _buildDrawerItem(
            icon: Icons.person_add_rounded,
            title: "Invite friends",
            gradient: [
              myAppColors.secondaryColor.withOpacity(0.12),
              myAppColors.secondaryColor.withOpacity(0.04),
            ],
            iconColor: myAppColors.secondaryColor,
            onTap: () {},
          ),
          _buildDrawerItem(
            icon: Icons.logout_rounded,
            title: "Log out",
            gradient: [
              Colors.red.withOpacity(0.12),
              Colors.red.withOpacity(0.04),
            ],
            iconColor: Colors.red[400]!,
            onTap: () {},
          ),
          _buildDrawerItem(
            icon: Icons.apps_rounded,
            title: "Other apps",
            gradient: [
              myAppColors.accentColor.withOpacity(0.12),
              myAppColors.accentColor.withOpacity(0.04),
            ],
            iconColor: myAppColors.accentColor,
            onTap: () {},
          ),
          _buildDrawerItem(
            icon: Icons.info_rounded,
            title: "About developers",
            gradient: [
              myAppColors.primaryColor.withOpacity(0.15),
              myAppColors.primaryColor.withOpacity(0.05),
            ],
            iconColor: myAppColors.primaryColor,
            onTap: () {},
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
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 16),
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