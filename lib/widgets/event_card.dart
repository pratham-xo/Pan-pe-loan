import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  final bool isPast;
  final child;
  const EventCard({super.key, required this.child,required this.isPast});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      width: 100,
      height: 50,
      decoration: BoxDecoration(
        color: isPast?Color(0xffffaa54):Color.fromARGB(255, 237, 208, 171),
        borderRadius: BorderRadius.circular(12)
      ),
      child: child,
    );
  }
}