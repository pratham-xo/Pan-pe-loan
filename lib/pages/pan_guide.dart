import 'package:flutter/material.dart';
import 'package:loan_app/widgets/desc_text.dart';
import 'package:loan_app/widgets/title_text.dart';

class PanGuide extends StatelessWidget {
  const PanGuide({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Guide')),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Card(
          elevation: 2,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleText(title: "1.Instant PAN Pe Loan"),
                  DescText(
                    text:
                        "Provides quick and easy loan options based on your PAN card. This feature helps you access instant loans without needing extensive paperwork.",
                  ),
                  SizedBox(height: 10),
                  TitleText(title: "2.Bank List"),
                  DescText(
                    text:
                        "Offers a list of all partnered banks. Users can browse and find banks that provide loan services or support specific financial operations.",
                  ),
                  SizedBox(height: 10),
                  TitleText(title: "3.IFSC Code"),
                  DescText(
                    text:
                        "Allows users to search for Indian Financial System Codes (IFSC) easily. This is helpful for making accurate and secure online transactions.",
                  ),
                  SizedBox(height: 10),
                  TitleText(title: "4.Instant Cash"),
                  DescText(
                    text:
                        "Enables quick disbursement of funds. Users can get immediate access to cash through approved loan options.",
                  ),
                  SizedBox(height: 10),
                  TitleText(title: "5.Cash Counter"),
                  DescText(
                    text: "Helps in tracking and managing your cash flow.",
                  ),
                  SizedBox(height: 10),
                  TitleText(title: "6.EMI Calculator"),
                  DescText(
                    text:
                        "Calculates Equated Monthly Installments based on loan amount, interest rate, and duration. It helps users plan their repayments effectively.",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
