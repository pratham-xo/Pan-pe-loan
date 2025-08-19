import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EmiCalc extends StatefulWidget {
  const EmiCalc({super.key});

  @override
  State<EmiCalc> createState() => _EmiCalcState();
}

class _EmiCalcState extends State<EmiCalc> {
  // Textediting controllers for getting input from textfields
  TextEditingController principlecntrl = TextEditingController();

  TextEditingController timeinyear = TextEditingController();

  TextEditingController roi = TextEditingController();

  // method to calculate emi
  double calculateEmi(double principle, double roi, double year) {
    double monthlyRate = roi / 12 / 100;
    int months = (year * 12).toInt();

    if (monthlyRate == 0) {
      return principle / months;
    }
    double emi =
        (principle * monthlyRate * pow(1 + monthlyRate, months)) /
        (pow(1 + monthlyRate, months) - 1);
    return emi;
  }

  @override
  Widget build(BuildContext context) {
    //focusScope helps us check our textfield and inbuilt keyboard
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(title: Text('EMI Calculator')),
        // apply singlechildscrollview to overcome renderpixel error
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  'Principle Amount',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Card(
                  elevation: 2,
                  child: TextField(
                    controller: principlecntrl,
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      hintText: 'Enter Principle Amount',
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.orangeAccent),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  'Rate of Interest',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Card(
                  elevation: 2,
                  child: TextField(
                    controller: roi,
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      hintText: 'Enter Rate Of Interest',
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.orangeAccent),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  'Time in year',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Card(
                  elevation: 2,
                  child: TextField(
                    controller: timeinyear,
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      hintText: 'Enter Time in year',
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.orangeAccent),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40),
              Center(
                child: (ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: CupertinoColors.activeOrange,
                  ),
                  onPressed: () {
                    double principle =
                        double.tryParse(principlecntrl.text) ?? 0;
                    double rate = double.tryParse(roi.text) ?? 0;
                    double years = double.tryParse(timeinyear.text) ?? 0;

                    double emi = calculateEmi(principle, rate, years);

                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        elevation: 2,
                        backgroundColor: CupertinoColors.activeOrange,
                        title: Text('Your EMI'),
                        content: Text(
                          "₹${emi.toStringAsFixed(2)}",
                          style: TextStyle(color: Colors.white, fontSize: 17),
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'Calculate',
                    style: TextStyle(color: Colors.white),
                  ),
                )),
              ),

              SizedBox(height: 20),

              Center(child: Image.asset('assets/Images/loan-approval 1.png')),
            ],
          ),
        ),
      ),
    );
  }
}
