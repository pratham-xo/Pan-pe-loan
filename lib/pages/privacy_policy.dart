import 'package:flutter/material.dart';
import 'package:loan_app/widgets/desc_text.dart';
import 'package:loan_app/widgets/title_text.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Privacy Policy')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          elevation: 2,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleText(title: '1. Introduction'),
                  DescText(
                    text:
                        "We value your privacy and are committed to protecting your personal information. This privacy policy outlines how we collect, use, and protect your data.",
                  ),
                  SizedBox(height: 12.0),
                  TitleText(title: '2. Information Collection'),
                  DescText(
                    text:
                        "We may collect personal information such as your name, PAN number, contact details, and loan preferences to help facilitate your loan application.",
                  ),

                  SizedBox(height: 12.0),
                  TitleText(title: '3. Use of Information'),
                  DescText(
                    text:
                        "The collected data is used solely to provide better loan-matching services and improve user experience. We do not sell or share your information with third parties without consent.",
                  ),

                  SizedBox(height: 12.0),
                  TitleText(title: '4. Data Security'),
                  DescText(
                    text:
                        "We implement appropriate measures to protect your data against unauthorized access, alteration, disclosure, or destruction.",
                  ),
                  SizedBox(height: 12.0),
                  TitleText(title: '5. Changes to Policy'),
                  DescText(
                    text:
                        "We may update this policy periodically. Please check this page regularly for updates.",
                  ),
                  SizedBox(height: 12.0),
                  TitleText(title: "6. Contact Us"),
                  DescText(
                    text:
                        "If you have any questions about this policy, feel free to contact us through the app.",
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
