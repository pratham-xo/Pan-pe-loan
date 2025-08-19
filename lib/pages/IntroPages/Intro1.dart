import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:loan_app/pages/IntroPages/Intro2.dart';


class Intro1 extends StatelessWidget {
  const Intro1({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Stack(
        children: [
          Container(decoration: BoxDecoration(color: Colors.white)),

          Positioned(
            top: height * 0.1,
            left: width * 0.0,
            child: Image.asset('assets/decoration/Ellipse 1957.png'),
          ),

          Positioned(
            right: width * 0.0,
            child: Image.asset('assets/decoration/Ellipse 1956.png'),
          ),

          Positioned(
            top: height / 4,
            right: 0,
            left: 0,
            child: Center(
              child: Image.asset(
                'assets/Images/onboard1.png',
                height: height / 3,
              ),
            ),
          ),

          Positioned(
            bottom: height / 2.8,
            right: 0,
            left: 0,
            child: Center(
              child: Text(
                'Easy Loans Access',
                style: TextStyle(
                  color: Colors.deepOrangeAccent,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Positioned(
            bottom: height / 3.5,
            right: width * 0.1,
            left: width * 0.1,
            child: Text(
              ' Instant loans with PAN card\n your key to quick and easy financing!',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w400),
            ),
          ),

          Positioned(
            bottom: height / 5,
            right: 0,
            left: 0,

            child: Center(
              child: Image.asset('assets/Images/page_indicator.png'),
            ),
          ),

          Positioned(
            bottom: height / 9,
            height: height / 15,
            right: 0,
            left: 0,
            child: InkWell(
              onTap: () {
                Get.to(() => Intro2());
              },
              child: Center(child: Image.asset('assets/Images/arrow.png')),
            ),
          ),

          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Image.asset(
              'assets/Images/bottom.png',
              height: height * 0.07,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
