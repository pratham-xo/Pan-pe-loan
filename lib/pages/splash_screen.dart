import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loan_app/pages/IntroPages/Intro1.dart';
import 'package:loan_app/pages/auth/google_auth.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
   
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 249, 156, 62),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              'assets/Images/loan_splash.png',
              width: width / 1.2,
            ),
          ),
          SizedBox(height: 18),
           ElevatedButton.icon(
          icon: const Icon(Icons.login),
          label: const Text("Sign in with Google"),
          onPressed: () async {
            final user = await AuthService().signInWithGoogle();
            if (user != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Welcome ${user.displayName}!")),
              );
            }
          },
        ),
        ],
      ),
    );
  }
}
