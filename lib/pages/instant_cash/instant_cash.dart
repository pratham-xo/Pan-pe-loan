import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loan_app/pages/instant_cash/cashmama.dart';
import 'package:loan_app/pages/instant_cash/m_pokket.dart';

class InstantCash extends StatelessWidget {
  const InstantCash({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(title: Text('Instant Cash')),
      body: Column(
        children: [
          Container(
            height: height / 5.4,
            width: width / 1,
            margin: EdgeInsets.all(16),
            child: Card(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 12.0, top: 12.0),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'mPokket',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            '₹500-₹5000',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Interest rate - 0.035%/Day'),
                            Container(
                              margin: EdgeInsets.only(right: 12.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Color(0xffffaa54),
                              ),
                              height: 50,
                              width: 100,
                              child: Center(
                                child: GestureDetector(
                                  onTap: () {
                                    Get.to(() => Mpokket());
                                  },
                                  child: Text(
                                    "Apply",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                ],
              ),
            ),
          ),
          Container(
            height: height / 5.4,
            width: width / 1,
            margin: EdgeInsets.all(16),
            child: Card(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 12.0, top: 12.0),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'CashMama',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            '₹1000-₹5000',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Interest rate - 0.98%/Day'),
                            Container(
                              margin: EdgeInsets.only(right: 12.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Color(0xffffaa54),
                              ),
                              height: 50,
                              width: 100,
                              child: Center(
                                child: GestureDetector(
                                  onTap: () {
                                    Get.to(() => CashMama());
                                  },
                                  child: Text(
                                    "Apply",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Image.asset(
            'assets/Images/loan-approval 1.png',
            height: height / 2.8,
            width: width * 0.97,
          ),
        ],
      ),
    );
  }
}
