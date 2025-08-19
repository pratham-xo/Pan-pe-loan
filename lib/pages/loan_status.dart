import 'package:flutter/material.dart';
import 'package:loan_app/widgets/timeline.dart';

class LoanStatus extends StatelessWidget {
  const LoanStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Loan Status')),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: ListView(
          children: [
            TimeLine(isFirst: true, isLast: false, isPast: true,eventCard: Text('Application Submitted'),),
            TimeLine(isFirst: false, isLast: false, isPast: true,eventCard: Text('KYC & Credit Check'),),
            TimeLine(isFirst: false, isLast: false, isPast: false,eventCard: Text('Loan Approved'),),
            TimeLine(isFirst: false, isLast: true, isPast: false,eventCard: Text('Amount Disbursed'),),
          ],
        ),
      ),
    );
  }
}
