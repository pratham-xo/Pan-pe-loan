import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:loan_app/controllers/bank_controller.dart';

class DistrictOption extends StatelessWidget {
  const DistrictOption({super.key});

  @override
  Widget build(BuildContext context) {
    var cntrl3 = Get.find<BankController>();
    List<String> maharashtraDistricts = [
      'Ahmednagar',
      'Akola',
      'Amravati',
      'Aurangabad',
      'Beed',
      'Bhandara',
      'Buldhana',
      'Chandrapur',
      'Dhule',
      'Gadchiroli',
      'Gondia',
      'Hingoli',
      'Jalgaon',
      'Jalna',
      'Kolhapur',
      'Latur',
      'Mumbai City',
      'Mumbai Suburban',
      'Nagpur',
      'Nanded',
      'Nandurbar',
      'Nashik',
      'Osmanabad',
      'Palghar',
      'Parbhani',
      'Pune',
      'Raigad',
      'Ratnagiri',
      'Sangli',
      'Satara',
      'Sindhudurg',
      'Solapur',
      'Thane',
      'Wardha',
      'Washim',
      'Yavatmal',
    ];

    return Scaffold(
      appBar: AppBar(title: Text('District')),
      body: ListView.builder(
        itemCount: maharashtraDistricts.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0,horizontal: 12.0),
            child: Card(
              elevation: 2,
              child: ListTile(
                title: Text(maharashtraDistricts[index],style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400),),
                onTap: () {
                  cntrl3.setDistrictName(maharashtraDistricts[index]);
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
