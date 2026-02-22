import 'dart:developer';

import 'package:computer_store/bloc/bottom_navbar_bloc.dart';
import 'package:computer_store/database/save_login.dart';
import 'package:computer_store/screen/view/auth/login_screen.dart';
import 'package:computer_store/screen/view/bottom_navbar_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  static final FirebaseAuth auth = FirebaseAuth.instance;
  static final GoogleSignIn googleSignIn = GoogleSignIn();
  static final SaveLogin saveLogin = SaveLogin();

  // ---------- Helpers ----------
  static void _resetToHomeTab(BuildContext context) {
    // Safe even if already 0
    context.read<BottomNavbarBloc>().add(SelectedBottomNav(index: 0));
  }

  static void _goHomeAndClearStack(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => BottomNavbarScreen()),
      (route) => false,
    );
  }

  static void _goLoginAndClearStack(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
      (route) => false,
    );
  }

  static void _snack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  // ---------- Sign up ----------
  static Future<bool> signup(
    BuildContext context,
    String email,
    String password,
  ) async {
    try {
      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // You can decide this behavior:
      // If you want signup to always stay logged in:
      await saveLogin.login();

      _resetToHomeTab(context);
      _goHomeAndClearStack(context);
      return true;
    } catch (e) {
      log("Signup Error: $e");
      _snack(context, "Signup failed: $e");
      return false;
    }
  }

  // ---------- Sign in (Email/Password) ----------
  static Future<bool> signin(
    BuildContext context,
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);

      // RememberMe controls your SharedPreferences only
      if (rememberMe) {
        await saveLogin.login();
      } else {
        await saveLogin.logout();
      }

      _resetToHomeTab(context);
      _goHomeAndClearStack(context);
      return true;
    } catch (e) {
      log("Login Error: $e");
      _snack(context, "Login failed: $e");
      return false;
    }
  }

  // ---------- Sign in with Google ----------
  static Future<bool> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) return false; // user canceled

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await auth.signInWithCredential(credential);

      // If you want Google login to be remembered automatically:
      await saveLogin.login();

      _resetToHomeTab(context);
      _goHomeAndClearStack(context);
      _snack(context, "Signed in with Google");
      return true;
    } catch (e) {
      log("Google Sign-In Error: $e");
      _snack(context, "Google Sign-In failed: $e");
      return false;
    }
  }

  // ---------- Sign out ----------
  static Future<void> signout(BuildContext context) async {
  try {
    await saveLogin.logout();        // SharedPreferences
    await auth.signOut();            // Firebase

    // Google signOut (safe)
    try {
      await googleSignIn.signOut();
    } catch (_) {}

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
      (route) => false,
    );
  } catch (e) {
    log("Signout Error: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Logout failed: $e")),
    );
  }
}

}
