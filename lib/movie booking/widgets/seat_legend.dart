import 'package:flutter/material.dart';

class SeatLegend extends StatelessWidget {
  const SeatLegend({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 120,
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            spreadRadius: 6,
            blurRadius: 6,
            color: Colors.black12,
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'SCREEN THIS WAY',
            style: TextStyle(
              color: Color(0xff5f49f2),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 10,
                width: 10,
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Available',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(width: 16),
              Container(
                height: 10,
                width: 10,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Occupied',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(width: 16),
              Container(
                height: 10,
                width: 10,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  color: const Color(0xff5f49f2),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Selected',
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
