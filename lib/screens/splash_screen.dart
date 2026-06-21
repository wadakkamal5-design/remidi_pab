import 'dart:async';

import 'package:flutter/material.dart';

import '../services/session_service.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    startSplash();
  }

  Future<void> startSplash() async {

    await Future.delayed(
      const Duration(seconds: 3),
    );
    if (!mounted) return;
    bool isLogin =
        await SessionService.getLoginStatus();
    if (!mounted) return;
    if (isLogin) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            Image.asset(
              "assets/images/logo.png",
              width: 180,
            ),

            const SizedBox(
              height: 20,
            ),

            const CircularProgressIndicator(),

            const SizedBox(
              height: 20,
            ),

            const Text(
              "SpaceNews Core",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}