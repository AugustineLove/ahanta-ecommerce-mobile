
import 'package:flutter/material.dart';
import 'package:new_ecommerce/providers/auth_provider.dart';
import 'package:new_ecommerce/views/login.dart';
import 'package:new_ecommerce/views/welcome.dart';
import 'package:new_ecommerce/widgets/bottomNavBar.dart';
import 'package:provider/provider.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    // if (auth.isLoading) {
    //   return const Scaffold(
    //     body: Center(child: CircularProgressIndicator()),
    //   );
    // }

    return auth.user != null ? const MainPageWithFloatingNav() : const WelcomeScreen();
  }
}