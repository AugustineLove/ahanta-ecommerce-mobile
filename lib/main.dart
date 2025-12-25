import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:new_ecommerce/firebase_options.dart';
import 'package:new_ecommerce/providers/auth_provider.dart';
import 'package:new_ecommerce/providers/auth_wrapper.dart';
import 'package:new_ecommerce/views/login.dart';
import 'package:new_ecommerce/views/signup.dart';
import 'package:new_ecommerce/views/welcome.dart';
import 'package:new_ecommerce/widgets/bottomNavBar.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: MaterialApp(
        title: 'Shalin',
        debugShowCheckedModeBanner: false,
        home: const AuthWrapper(),
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        routes: {
          '/login': (_) => const LoginPage(),
          '/signup': (_) => const SignUP(),
          '/home': (_) => const MainPageWithFloatingNav(),
        },
      ),
    );
  }
}