import 'package:flutter/material.dart';

class EmiTerm extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;
  const EmiTerm({
    Key? key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: isSelected
            ? LinearGradient(
                colors: [Colors.deepOrange.shade400, Colors.orange.shade200],
              )
            : LinearGradient(colors: [Colors.grey.shade500]),
      ),
      child: Text(text,style: TextStyle(color: isSelected?Colors.white:Colors.black),),
    );
  }
}
