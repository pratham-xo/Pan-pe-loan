import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:loan_app/pages/home_page.dart';
import 'package:lottie/lottie.dart';

class Approval extends StatefulWidget {
  const Approval({super.key});

  @override
  State<Approval> createState() => _ApprovalState();
}

class _ApprovalState extends State<Approval> {
  @override
  void initState() {
    Timer(Duration(seconds: 3), () {
      Get.to(() => HomePage());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: LottieBuilder.asset(
          'assets/animation/Animation - 1751195724520.json',
        ),
      ),
    );
  }
}
