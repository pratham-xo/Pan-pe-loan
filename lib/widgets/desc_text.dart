// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class DescText extends StatelessWidget {
  final String text;
  const DescText({
    Key? key,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(text,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.black),);
  }
}
