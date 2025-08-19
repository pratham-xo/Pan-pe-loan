import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:loan_app/controllers/bank_controller.dart';

class BankOption extends StatelessWidget {
  const BankOption({super.key});

  @override
  Widget build(BuildContext context) {
    var cntrl = Get.find<BankController>();
    List<String> indianBanks = [
  'State Bank of India',
  'Punjab National Bank',
  'Bank of Baroda',
  'Canara Bank',
  'Union Bank of India',
  'Bank of India',
  'Indian Bank',
  'Central Bank of India',
  'Indian Overseas Bank',
  'UCO Bank',
  'Bank of Maharashtra',
  'Punjab & Sind Bank',
  'HDFC Bank',
  'ICICI Bank',
  'Axis Bank',
  'Kotak Mahindra Bank',
  'IndusInd Bank',
  'Yes Bank',
  'IDFC FIRST Bank',
  'RBL Bank',
  'Federal Bank',
  'South Indian Bank',
  'Karnataka Bank',
  'City Union Bank',
  'Bandhan Bank',
  'DCB Bank',
  'Jammu & Kashmir Bank',
  'Tamilnad Mercantile Bank',
  'Karur Vysya Bank',
  'IDBI Bank'
];

    return Scaffold(
      appBar: AppBar(title: Text('Bank Names')),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0,horizontal: 12.0),
            child: Card(
              elevation: 2,
              child: ListTile(
                title: Text(indianBanks[index],style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400)),
                onTap: () {
                  cntrl.setBankName(indianBanks[index]);
                  Get.back();
                },
              ),
            ),
          );
        },
       
        itemCount: indianBanks.length,
      ),
    );
  }
}
