// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class BankNames extends StatelessWidget {
  final String bankName;
  final VoidCallback onTap;
  const BankNames({Key? key, required this.bankName, required this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    //custom widget for banknames
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Card(
        elevation: 2,
        child: ListTile(
          leading: Text(
            bankName,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          trailing: IconButton(
            onPressed: onTap,
            icon: Icon(Icons.arrow_forward),
          ),
        ),
      ),
    );
  }
}
