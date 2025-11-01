import 'package:flutter/material.dart';

class PriceRow extends StatelessWidget {
  const PriceRow({required this.text, super.key});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(
          width: 50,
          child: Divider(
            color: Color(0xff5f49f2),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(fontSize: 12),
        ),
        const SizedBox(width: 4),
        const SizedBox(
          width: 50,
          child: Divider(
            color: Color(0xff5f49f2),
          ),
        ),
      ],
    );
  }
}
