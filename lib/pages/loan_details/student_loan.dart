import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:loan_app/pages/approval.dart';
import 'package:loan_app/widgets/loan_amountcards.dart';

class StudentLoan extends StatefulWidget {
  const StudentLoan({super.key});

  @override
  State<StudentLoan> createState() => _PersonalLoanState();
}

class _PersonalLoanState extends State<StudentLoan> {
  final List<String> loanAmount = [
    '50000',
    '100000',
    '1000000',
    '1500000',
    '2000000',
    '3000000',
  ];
  final List<String> emiTerm = ['3', '6', '12', '24', '36', '48'];

  int selectedLoan = 0;
  int selectedEmiTerm = 0;

  final Gradient bgcolor = LinearGradient(
    colors: [Colors.deepOrange.shade400, Colors.orange.shade200],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const double _annualInterestRate = 10.0;

  double calculateEmi() {
    // Get the selected principal amount
    final double principal = double.parse(loanAmount[selectedLoan]);

    // Get the selected loan term in months
    final int termInMonths = int.parse(emiTerm[selectedEmiTerm]);

    // Convert annual interest rate to monthly interest rate (as a decimal)
    final double monthlyInterestRate = (_annualInterestRate / 100) / 12;

    if (principal <= 0 || termInMonths <= 0) {
      return 0.0;
    }

    if (monthlyInterestRate == 0) {
      return principal / termInMonths;
    }

    final double powerFactor = (1 + monthlyInterestRate);
    final double numerator =
        monthlyInterestRate * (pow(powerFactor, termInMonths));
    final double denominator = (pow(powerFactor, termInMonths) - 1);

    if (denominator == 0) {
      return 0.0;
    }

    final double emi = principal * (numerator / denominator);

    // Return EMI rounded to 2 decimal places
    return double.parse(emi.toStringAsFixed(2));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final double monthlyEmi = calculateEmi();
    return Scaffold(
      appBar: AppBar(title: Text('Student Loan')),
      body: Column(
        children: [
          Row(
            children: [
              Flexible(
                child: Image.asset(
                  'assets/Images/bottom.png',
                  fit: BoxFit.fill,
                  height: height / 10,
                  width: double.infinity,
                ),
              ),
            ],
          ),
          SizedBox(height: 18),
          Card(
            elevation: 2,
            child: Container(
              height: height * 0.20,
              width: width * 0.90,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 12.0),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'Select loan amount',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 3,
                      childAspectRatio: 2.5,
                      shrinkWrap: true,
                      physics:
                          const NeverScrollableScrollPhysics(), // if you don't want it to scroll
                      padding: const EdgeInsets.all(
                        10,
                      ), // Padding around the entire grid
                      mainAxisSpacing: 15, // Spacing between rows
                      crossAxisSpacing: 15, // Spacing between columns
                      children: List.generate(loanAmount.length, (index) {
                        return LoanAmountcards(
                          text: loanAmount[index],
                          isSelected: index == selectedLoan,
                          onTap: () {
                            setState(() {
                              selectedLoan = index;
                            });
                          },
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 18),
          Card(
            elevation: 2,
            child: Container(
              height: height * 0.20,
              width: width * 0.90,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 12.0),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'EMI Term',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 3,
                      childAspectRatio: 2.5,
                      shrinkWrap: true,
                      physics:
                          const NeverScrollableScrollPhysics(), // if you don't want it to scroll
                      padding: const EdgeInsets.all(
                        10,
                      ), // Padding around the entire grid
                      mainAxisSpacing: 15, // Spacing between rows
                      crossAxisSpacing: 15, // Spacing between columns
                      children: List.generate(loanAmount.length, (index) {
                        return LoanAmountcards(
                          text: emiTerm[index],
                          isSelected: index == selectedEmiTerm,
                          onTap: () {
                            setState(() {
                              selectedEmiTerm = index;
                            });
                          },
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 18),
          Card(
            elevation: 2,
            child: Container(
              width: width * 0.90,
              height: height * 0.08,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 12.0),
                    child: Text(
                      'Monthly emi amount',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 12.0),
                    child: Container(
                      height: 40,
                      width: 100,
                      decoration: BoxDecoration(
                        gradient: bgcolor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text('₹${monthlyEmi.toStringAsFixed(2)}'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          InkWell(
            onTap: () {
              Get.off(() => Approval());
            },
            child: Container(
              height: height * 0.07,
              width: width * 0.60,
              decoration: BoxDecoration(
                gradient: bgcolor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  'Apply For Loan',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
