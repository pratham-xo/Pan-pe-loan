import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:loan_app/pages/bankpages/axis_bank.dart';
import 'package:loan_app/pages/bankpages/hdfc_bank.dart';
import 'package:loan_app/pages/bankpages/icici_bank.dart';
import 'package:loan_app/pages/bankpages/sbi_bank.dart';
import 'package:loan_app/widgets/bank_names.dart';

class BankList extends StatelessWidget {
  const BankList({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Bank info')),
        body: Column(
          children: [
            SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.black, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color:  Color(0xffffaa54),width: 2)
                  )
                ),
              ),
            ),
            SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: BankNames(
                bankName: 'Axis Bank',
                onTap: () {
                  Get.to(() => AxisBank());
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: BankNames(
                bankName: 'icici Bank',
                onTap: () {
                  Get.to(() => IciciBank());
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: BankNames(
                bankName: 'Hdfc Bank',
                onTap: () {
                  Get.to(() => HdfcBank());
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: BankNames(
                bankName: 'State Bank Of India',
                onTap: () {
                  Get.to(() => SbiBank());
                },
              ),
            ),
            SizedBox(height: 16),
            Image.asset('assets/Images/loan-approval 1.png'),
          ],
        ),
      ),
    );
  }
}
