import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loan_app/controllers/note_controller.dart';
import 'package:loan_app/widgets/dynamic_cc.dart';

class CashCounter extends StatelessWidget {
  const CashCounter({super.key});

  @override
  Widget build(BuildContext context) {
    var cntrl = Get.put(CashCounterController());
    return Scaffold(
      appBar: AppBar(title: Text('Cash Counter')),
      body: Center(
        child: ListView(
          children: [
            Column(
              children: [
                CashCard(imagePath: 'assets/Images/500.png',noteCount: cntrl.note500,),
                SizedBox(height: 2),
                CashCard(imagePath: 'assets/Images/200note.png',noteCount: cntrl.note200 ),
                SizedBox(height: 2),
                CashCard(imagePath: 'assets/Images/100note.png',noteCount: cntrl.note100,),
                SizedBox(height: 2),
                CashCard(imagePath: 'assets/Images/50note.png',noteCount: cntrl.note50,),
                SizedBox(height: 2),
                CashCard(imagePath: 'assets/Images/20note.png',noteCount: cntrl.note20,),
                SizedBox(height: 2),
                CashCard(imagePath: 'assets/Images/10note.png',noteCount: cntrl.note10,),
              ],
            ),

            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: Obx(()=> Container(
                    width: 180,
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.orange,
                      ),
                      child: Center(
                        child: Text(
                          'Total Cash: ₹${cntrl.totalAmount}',
                          style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
