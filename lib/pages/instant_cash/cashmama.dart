import 'package:flutter/material.dart';

class CashMama extends StatelessWidget {
  const CashMama({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(title: Text('CashMama')),

      body: Center(
        child: Column(
          children: [
            Image.asset('assets/Images/loan-approval 1.png'),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Card(
                elevation: 2,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  height: height / 3.2,
                  width: width / 1,
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12.0, left: 12.0),
                          child: Text(
                            'Requirement for Application',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                       SizedBox(height: 10,),
                      Container(
                        height: 50,
                        width: 300,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey.shade400,
                        ),
                        child: Center(
                          child: Text(
                            'Age range 18-50 year old',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      
                      Container(
                        height: 50,
                        width: 300,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey.shade400,
                        ),
                        child: Center(
                          child: Text(
                            'Identity Card',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                       Container(
                        height: 50,
                        width: 300,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey.shade400,
                        ),
                        child: Center(
                          child: Text(
                            'Phone Number',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),
             SizedBox(height: 8.0,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Card(
                elevation: 2,
                child: Container(
                  height: height/6,
                  width: width/1,
                  decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(10)
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 12.0,top: 12.0),
                            child: Text('Amount :',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w300),),
                          ),
                         
                          Padding(
                            padding: const EdgeInsets.only(right: 12.0,top: 12.0),
                            child: Text('₹1000-₹5000',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 12.0,top: 12.0),
                            child: Text('Interest Rate :',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w300),),
                          ),
                        
                          Padding(
                            padding: const EdgeInsets.only(right: 12.0,top: 12.0),
                            child: Text('0.98%/Day',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                          )
                        ],
                      ),
                       Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 12.0,top: 12.0),
                            child: Text('Term of Loan :',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w300),),
                          ),
                         
                          Padding(
                            padding: const EdgeInsets.only(right: 12.0,top: 12.0),
                            child: Text('60-365 Days',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
