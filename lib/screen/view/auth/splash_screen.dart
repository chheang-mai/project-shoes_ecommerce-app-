import 'package:computer_store/database/save_login.dart';
import 'package:computer_store/screen/view/auth/register_sreen.dart';
import 'package:computer_store/screen/view/bottom_navbar_screen.dart';
import 'package:computer_store/theme/colors.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
<<<<<<< HEAD
  
=======
  final SaveLogin saveLogin = SaveLogin();
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb

  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
<<<<<<< HEAD
  await Future.delayed(const Duration(seconds: 2));
  if (!mounted) return;

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => BottomNavbarScreen()),
  );
}

=======
    await Future.delayed(const Duration(seconds: 2));

    final isLoggedIn = await saveLogin.isLoggedIn();

    if (!mounted) return; // 🔑 important

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => isLoggedIn ? BottomNavbarScreen() : RegisterSreen(),
      ),
    );
  }
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/bg.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 130),
<<<<<<< HEAD
            Image.asset("assets/images/logoShoes.png"),
            const SizedBox(height: 20),
            Center(
              child: Text(
                "WELCOM !",
                style: TextStyle(
                  fontSize: 35,
                  color: Colors.white,
=======
            Image.asset("assets/images/logoComputer.png"),
            const SizedBox(height: 20),
            Center(
              child: Text(
                "Ecommerce Shoese",
                style: TextStyle(
                  fontSize: 35,
                  color: Color(Colorr.primaryColorLitter),
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
