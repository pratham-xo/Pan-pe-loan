import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loan_app/controllers/bank_controller.dart';
import 'package:loan_app/pages/ifsc/bank_option.dart';
import 'package:loan_app/pages/ifsc/district_option.dart';
import 'package:loan_app/pages/ifsc/state_option.dart';

class IfscCode extends StatelessWidget {
  const IfscCode({super.key});

  @override
  Widget build(BuildContext context) {
    var bankcntrl = Get.put(BankController());
    return Scaffold(
      appBar: AppBar(title: Text('IFSC Code')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(child: Image.asset('assets/Images/loan-approval 1.png')),
            SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Bank Name',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
                ),
              ),
            ),

            Obx(() {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  elevation: 2,
                  child: ListTile(
                    title: Text(
                      '${bankcntrl.bankName.isEmpty ? 'Select Bank' : bankcntrl.bankName.value}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        Get.to(() => BankOption());
                      },
                      icon: Icon(Icons.arrow_forward, color: Colors.orange),
                    ),
                  ),
                ),
              );
            }),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'State Name',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
                ),
              ),
            ),
            Obx(() {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  elevation: 2,
                  child: ListTile(
                    title: Text(
                      '${bankcntrl.stateName.isEmpty ? 'Select State' : bankcntrl.stateName.value}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        Get.to(() => StateOption());
                      },
                      icon: Icon(Icons.arrow_forward, color: Colors.orange),
                    ),
                  ),
                ),
              );
            }),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'District Name',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
                ),
              ),
            ),
            Obx(() {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  elevation: 2,
                  child: ListTile(
                    title: Text(
                      '${bankcntrl.districtName.isEmpty ? 'Select District' : bankcntrl.districtName.value}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        Get.to(() => DistrictOption());
                      },
                      icon: Icon(Icons.arrow_forward, color: Colors.orange),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
