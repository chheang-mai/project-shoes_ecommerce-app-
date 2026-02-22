import 'dart:developer';
<<<<<<< HEAD

import 'package:computer_store/bloc/bottom_navbar_bloc.dart';
=======
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb
import 'package:computer_store/database/save_login.dart';
import 'package:computer_store/screen/view/auth/login_screen.dart';
import 'package:computer_store/screen/view/bottom_navbar_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
<<<<<<< HEAD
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
=======
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  static FirebaseAuth auth = FirebaseAuth.instance;
  static SaveLogin saveLogin = SaveLogin();

  // Sign up
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb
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
<<<<<<< HEAD

      // You can decide this behavior:
      // If you want signup to always stay logged in:
      await saveLogin.login();

      _resetToHomeTab(context);
      _goHomeAndClearStack(context);
      return true;
    } catch (e) {
      log("Signup Error: $e");
      _snack(context, "Signup failed: $e");
=======
      await saveLogin.login();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => BottomNavbarScreen()),
      );
      return true;
    } catch (e) {
      log("Signup Error: ${e.toString()}");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Signup failed: ${e.toString()}")));
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb
      return false;
    }
  }

<<<<<<< HEAD
  // ---------- Sign in (Email/Password) ----------
=======
  // Sign in
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb
  static Future<bool> signin(
    BuildContext context,
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);

<<<<<<< HEAD
      // RememberMe controls your SharedPreferences only
=======
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb
      if (rememberMe) {
        await saveLogin.login();
      } else {
        await saveLogin.logout();
      }

<<<<<<< HEAD
      _resetToHomeTab(context);
      _goHomeAndClearStack(context);
      return true;
    } catch (e) {
      log("Login Error: $e");
      _snack(context, "Login failed: $e");
=======
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => BottomNavbarScreen()),
      );
      return true;
    } catch (e) {
      log("Login Error: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login failed: ${e.toString()}")));
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb
      return false;
    }
  }

<<<<<<< HEAD
  // ---------- Sign in with Google ----------
  static Future<bool> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) return false; // user canceled
=======
  // Sign out
  static Future<void> signout(BuildContext context) async {
    await googleSignIn.signOut(); // Google
    await auth.signOut(); // Firebase
    await saveLogin.logout(); // SharedPreferences

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  static GoogleSignIn googleSignIn = GoogleSignIn();
  static Future<void> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) return;
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await auth.signInWithCredential(credential);

<<<<<<< HEAD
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

=======
      await saveLogin.login();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => BottomNavbarScreen()),
      );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Signed in with Google")));
    } catch (e) {
      log("Google Sign-In Error: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Google Sign-In failed")));
    }
  }
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb
}
