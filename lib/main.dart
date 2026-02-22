import 'package:computer_store/bloc/bottom_navbar_bloc.dart';
import 'package:computer_store/bloc/cart_bloc.dart';
import 'package:computer_store/bloc/counter_bloc.dart';
import 'package:computer_store/bloc/favorite_bloc.dart';
<<<<<<< HEAD
import 'package:computer_store/screen/view/auth/login_screen.dart';
import 'package:computer_store/screen/view/auth/splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
=======
import 'package:computer_store/database/save_login.dart';
import 'package:computer_store/screen/view/auth/login_screen.dart';
import 'package:computer_store/screen/view/auth/splash_screen.dart';
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

<<<<<<< HEAD
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => BottomNavbarBloc()),
        BlocProvider(create: (_) => CounterBloc()),
        BlocProvider(create: (_) => CartBloc()),
        BlocProvider(create: (_) => FavoriteBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            return snap.hasData ? SplashScreen() :  LoginScreen();
          },
        ),
=======
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  SaveLogin s = SaveLogin();
  bool? isLogin;

  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  void checkLogin() async {
    final status = await s.isLoggedIn();
    setState(() {
      isLogin = status;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLogin == null) {
      // Loading while checking login
      return const MaterialApp(
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => BottomNavbarBloc()),
        BlocProvider(create: (context) => CounterBloc()),
        BlocProvider(create: (context) => CartBloc()),
        BlocProvider(create: (context) => FavoriteBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: isLogin! ? SplashScreen() : LoginScreen(),
>>>>>>> 3d90afdbb52cea255554aa2b46bff6076dbd25cb
      ),
    );
  }
}
