import 'package:computer_store/bloc/bottom_navbar_bloc.dart';
import 'package:computer_store/bloc/cart_bloc.dart';
import 'package:computer_store/bloc/counter_bloc.dart';
import 'package:computer_store/bloc/favorite_bloc.dart';
import 'package:computer_store/screen/view/auth/login_screen.dart';
import 'package:computer_store/screen/view/auth/splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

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
      ),
    );
  }
}
