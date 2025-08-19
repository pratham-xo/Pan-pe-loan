import 'package:flutter/material.dart';

class LoanAmountcards extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const LoanAmountcards({
    Key? key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Define colors and styles based on selection state
    final Color textColor = isSelected ? Colors.white : Colors.black87;
    final FontWeight textWeight = FontWeight.w600;
    final Gradient backgroundGradient = isSelected
        ? LinearGradient(
            colors: [Colors.deepOrange.shade400, Colors.orange.shade200],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : LinearGradient(
            colors: [Colors.grey.shade400, Colors.grey.shade200],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          onTap(); 
        },
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: backgroundGradient,
          ),
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: TextStyle(color: textColor, fontWeight: textWeight),
              child: Text(text),
            ),
          ),
        ),
      ),
    );
  }
}
