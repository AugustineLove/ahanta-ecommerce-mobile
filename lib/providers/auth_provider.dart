import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:new_ecommerce/constants/appConstants.dart';
import 'package:new_ecommerce/views/navigation.dart';
import 'package:provider/provider.dart';
import 'auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? user;
  bool isLoading = false;

  AuthProvider() {
    _auth.authStateChanges().listen((u) {
      user = u;
      notifyListeners();
    });
  }

  Future<String> signIn(String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();
      final user = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      logger.d( "User signed in: ${user.user?.uid} ");
      return 'Success';
    } on FirebaseAuthException catch (e) {
      logger.d( "Sign in error: ${e.message} ");
      return e.message ?? 'Login failed';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signUp(String fullName, String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await cred.user!.updateDisplayName(fullName);
      await cred.user!.reload();
      user = _auth.currentUser;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Signup failed';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut(BuildContext context) async {
    await _auth.signOut();
  }
}

