import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:loan_app/pages/bankpages/bank_list.dart';
import 'package:loan_app/pages/cash_counter.dart';
import 'package:loan_app/pages/emi_calcpage.dart';
import 'package:loan_app/pages/ifsc/ifsc_code.dart';
import 'package:loan_app/pages/instant_cash/instant_cash.dart';
import 'package:loan_app/pages/instant_pan_loan.dart';
import 'package:loan_app/pages/loan_status.dart';
import 'package:loan_app/pages/pan_guide.dart';
import 'package:loan_app/pages/privacy_policy.dart';
import 'package:loan_app/widgets/home_cards.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double rating = 3.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepOrange.shade400, Colors.orange.shade200],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Container(
                width: double.infinity,
                child: Icon(CupertinoIcons.person, size: 50),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 12.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Top Features',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            SizedBox(height: 10),
            ListTile(
              leading: Image.asset('assets/icons/drawer_icon1.png'),
              title: Text('Instant Pan Pe Loan'),
              trailing: InkWell(
                onTap: () {
                  Get.to(() => InstantPanLoan());
                },
                child: Icon(Icons.arrow_forward),
              ),
            ),
            ListTile(
              leading: Image.asset('assets/icons/drawer_icon2.png'),
              title: Text('Bank List'),
              trailing: InkWell(
                onTap: () {
                  Get.to(() => BankList());
                },
                child: Icon(Icons.arrow_forward),
              ),
            ),
            ListTile(
              leading: Image.asset('assets/icons/drawer_icon3.png'),
              title: Text('IFSC Code'),
              trailing: InkWell(
                onTap: () {
                  Get.to(() => IfscCode());
                },
                child: Icon(Icons.arrow_forward),
              ),
            ),
            ListTile(
              leading: Image.asset('assets/icons/drawer_icon4.png'),
              title: Text('Instant Cash'),
              trailing: InkWell(
                onTap: () {
                  Get.to(() => InstantCash());
                },
                child: Icon(Icons.arrow_forward),
              ),
            ),
            ListTile(
              leading: Image.asset('assets/icons/drawer_icon5.png'),
              title: Text('Cash Counter'),
              trailing: InkWell(
                onTap: () {
                  Get.to(() => CashCounter());
                },
                child: Icon(Icons.arrow_forward),
              ),
            ),
            ListTile(
              leading: Image.asset('assets/icons/drawer_icon6.png'),
              title: Text('EMI Calculator'),
              trailing: InkWell(
                onTap: () {
                  Get.to(() => EmiCalc());
                },
                child: Icon(Icons.arrow_forward),
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(title: Text('Get loan on PanCard')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(child: Image.asset('assets/Images/loan_repayment.png')),
            SizedBox(height: 18),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.all(16),
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: [
                InkWell(
                  onTap: () {
                    Get.to(() => PanGuide());
                  },
                  child: HomeCards(
                    title: 'PAN पे Loan\nGuide',
                    icon: Icons.description,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.to(() => LoanStatus());
                  },
                  child: HomeCards(
                    title: 'Loan\n Status',
                    icon: Icons.assignment_turned_in,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.to(() => PrivacyPolicy());
                  },
                  child: HomeCards(
                    title: 'Privacy\nPolicy',
                    icon: Icons.privacy_tip,
                  ),
                ),
                InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          backgroundColor: Colors.white,
                          title: Image.asset(
                            'assets/Images/rate.png',
                            height: 60,
                          ),
                          actions: [
                            Align(
                              alignment: Alignment.center,
                              child: RatingBar.builder(
                                initialRating: rating,
                                minRating: 0,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemBuilder: (context, _) =>
                                    Icon(Icons.favorite, color: Colors.red),
                                onRatingUpdate: (newRating) {
                                  setState(() {
                                    rating = newRating;
                                  });
                                },
                              ),
                            ),
                            SizedBox(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Container(
                                    height: 40,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.deepOrange.shade400,
                                          Colors.orange.shade200,
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Go Back',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    exit(0);
                                  },
                                  child: Container(
                                    height: 40,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      border: BoxBorder.all(
                                        color: Colors.orange,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Exit',
                                        style: TextStyle(color: Colors.orange),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: HomeCards(title: 'Rate\nUs', icon: Icons.star_rate),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
