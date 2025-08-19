import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:loan_app/controllers/bank_controller.dart';

class StateOption extends StatelessWidget {
  const StateOption({super.key});

  @override
  Widget build(BuildContext context) {
    var cntrl2 = Get.find<BankController>();
    List<String> indianStates = [
      'Andhra Pradesh',
      'Arunachal Pradesh',
      'Assam',
      'Bihar',
      'Chhattisgarh',
      'Goa',
      'Gujarat',
      'Haryana',
      'Himachal Pradesh',
      'Jharkhand',
      'Karnataka',
      'Kerala',
      'Madhya Pradesh',
      'Maharashtra',
      'Manipur',
      'Meghalaya',
      'Mizoram',
      'Nagaland',
      'Odisha',
      'Punjab',
      'Rajasthan',
      'Sikkim',
      'Tamil Nadu',
      'Telangana',
      'Tripura',
      'Uttar Pradesh',
      'Uttarakhand',
      'West Bengal',
    ];

    return Scaffold(
      appBar: AppBar(title: Text('State Options')),
      body: ListView.builder(
        itemCount: indianStates.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0,horizontal: 12.0),
            child: Card(
              child: ListTile(
                title: Text(indianStates[index],style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400)),
                onTap: () {
                  cntrl2.setStateName(indianStates[index]);
                  Get.back();
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
