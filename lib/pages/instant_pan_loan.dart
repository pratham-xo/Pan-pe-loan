import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loan_app/pages/details/user_details2.dart';
import 'package:loan_app/pages/details/user_details3.dart';
import 'package:loan_app/pages/details/user_details4.dart';
import 'package:loan_app/pages/details/user_details5.dart';
import 'package:loan_app/pages/details/user_details6.dart';
import 'package:loan_app/pages/details/user_details.dart';
import 'package:loan_app/widgets/loan_type_cards.dart';

class InstantPanLoan extends StatelessWidget {
  const InstantPanLoan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Loan Type')),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(child: Image.asset('assets/Images/loan-approval 1.png')),
            SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: BouncingScrollPhysics(),
              padding: EdgeInsets.all(16),
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: [
                InkWell(
                  onTap: () {
                    Get.to(() => UserDetails());
                  },
                  child: LoanTypeCards(
                    title: 'Student Loan',
                    imagePath: 'assets/icons/student-reading.png',
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.to(() => UserDetails2());
                  },
                  child: LoanTypeCards(
                    title: 'Business Loan',
                    imagePath: 'assets/icons/loan.png',
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.to(() => UserDetails3());
                  },
                  child: LoanTypeCards(
                    title: 'Home Loan',
                    imagePath: 'assets/icons/home.png',
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.to(() => UserDetails4());
                  },
                  child: LoanTypeCards(
                    title: 'Personal Loan',
                    imagePath: 'assets/icons/loan (1).png',
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.to(() => UserDetails5());
                  },
                  child: LoanTypeCards(
                    title: 'Auto Loan',
                    imagePath: 'assets/icons/carloan.png',
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.to(() => UserDetails6());
                  },
                  child: LoanTypeCards(
                    title: 'PayDay Loan',
                    imagePath: 'assets/icons/payday-loan.png',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
