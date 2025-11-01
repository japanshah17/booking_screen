import 'package:flutter/material.dart';

import '../data models/seat_dm.dart';
import '../seat_status.dart';

class SeatWidget extends StatelessWidget {
  const SeatWidget({required this.seat, required this.onTap, super.key});
  final Seat seat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color color;
    Color? fontColor;
    switch (seat.status) {
      case SeatStatus.available:
        color = Colors.transparent;
      case SeatStatus.selected:
        {
          color = const Color(0xff5f49f2);
          fontColor = Colors.white;
        }
      case SeatStatus.booked:
        color = Colors.grey;
    }

    return InkWell(
      splashColor: const Color(0xff5f49f2).withOpacity(0.4),
      borderRadius: BorderRadius.circular(6),
      onTap: seat.status != SeatStatus.booked ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.all(4),
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.grey),
        ),
        child: Center(
          child: Text(
            '${seat.id}',
            style: TextStyle(
              color: fontColor ?? Colors.black,
              fontSize: 10,
            ),
          ),
        ),
      ),
    );
  }
}
