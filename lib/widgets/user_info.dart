// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class UserInfo extends StatelessWidget {
  final String hintText;
  final Widget label;
  final TextInputType keyBoard;
  final TextEditingController Cntrl;
  const UserInfo({
    Key? key,
    required this.hintText,
    required this.label,
    required this.keyBoard,
    required this.Cntrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0,vertical: 12.0),
      child: TextField(
        controller: Cntrl,
        keyboardType: keyBoard,
        decoration: InputDecoration(
        hintText: hintText,
        label: label,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.black)
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: const Color.fromARGB(255, 247, 167, 47))
        )
      )),
    );
  }
}
