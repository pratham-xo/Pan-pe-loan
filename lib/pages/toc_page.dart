import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loan_app/pages/home_page.dart';

class TocPage extends StatelessWidget {
  const TocPage({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(title: Text('Terms of use')),
      body: Column(
        children: [
          Center(
            child: Image.asset('assets/Images/toc.png', height: height * 0.70),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xffffaa54)),
            onPressed: () {
              Get.to(() => HomePage());
            },

            child: Text('I Agree', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
