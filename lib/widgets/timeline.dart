// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:loan_app/widgets/event_card.dart';
import 'package:timeline_tile/timeline_tile.dart';

class TimeLine extends StatelessWidget {
  final bool isFirst;
  final bool isLast;
  final bool isPast;
  final eventCard;
  const TimeLine({
    super.key,
    required this.isFirst,
    required this.isLast,
    required this.isPast,
    required this.eventCard,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: TimelineTile(
        isFirst: isFirst,
        isLast: isLast,
        indicatorStyle: IndicatorStyle(
          width: 30,
          iconStyle: IconStyle(
            iconData: Icons.done,
            color: isPast ? Colors.black : Color.fromARGB(255, 237, 208, 171),
          ),
          color: isPast
              ? Color(0xffffaa54)
              : Color.fromARGB(255, 237, 208, 171),
        ),
        beforeLineStyle: LineStyle(
          color: isPast
              ? Color(0xffffaa54)
              : const Color.fromARGB(255, 237, 208, 171),
        ),
        endChild: EventCard(isPast: isPast,child: eventCard,),
      ),
    );
  }
}
