import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:loan_app/pages/loan_details/payday_loan.dart';
import 'package:loan_app/widgets/user_info.dart';

class UserDetails6 extends StatelessWidget {
  const UserDetails6({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController name = TextEditingController();
    TextEditingController age = TextEditingController();
    TextEditingController email = TextEditingController();
    TextEditingController pan = TextEditingController();
    TextEditingController income = TextEditingController();
    final Gradient color = LinearGradient(
      colors: [Colors.deepOrange.shade400, Colors.orange.shade200],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
       
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(title: Text('User Details')),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset('assets/Images/loan-approval 1.png'),
                SizedBox(height: 12),
                UserInfo(
                  Cntrl: name,
                  hintText: 'Enter Full Name',
                  label: Text('Full Name'),
                  keyBoard: TextInputType.text,
                ),
                UserInfo(
                  Cntrl: age,
                  hintText: 'Enter Age',
                  label: Text('Age'),
                  keyBoard: TextInputType.number,
                ),
                UserInfo(
                  Cntrl: email,
                  hintText: 'Enter Email',
                  label: Text('Email Address'),
                  keyBoard: TextInputType.emailAddress,
                ),
                UserInfo(
                  Cntrl: pan,
                  hintText: 'Enter Pan Card Info',
                  label: Text('Pan Card Number'),
                  keyBoard: TextInputType.number,
                ),
                UserInfo(
                  Cntrl: income,
                  hintText: 'Enter Monthly Income',
                  label: Text('Monthly Income'),
                  keyBoard: TextInputType.number,
                ),
                SizedBox(height: 12),
                InkWell(
                  onTap: () {
                    if (name.text!='' &&
                        age.text !='' &&
                        email.text !='' &&
                        pan.text!='' &&
                        income.text!='') {
                      FocusScope.of(context).unfocus();
                      Get.to(() => PaydayLoan());
                    } else {
                      EasyLoading.showError('Please Enter All Details');
                    }
                  },
                  child: Container(
                    height: 40,
                    width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: color,
                    ),
                    child: Center(
                      child: Text('Next', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
