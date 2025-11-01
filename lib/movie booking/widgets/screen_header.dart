import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../store/booking_store.dart';

class ScreenHeader extends StatefulWidget implements PreferredSizeWidget {
  const ScreenHeader({required this.store, super.key});
  final BookingStore store;

  @override
  State<ScreenHeader> createState() => _ScreenHeaderState();

  @override
  Size get preferredSize => const Size.fromHeight(150);
}

class _ScreenHeaderState extends State<ScreenHeader> {
  final List<String> timeList = [
    '01:00 PM',
    '04:00 PM',
    '07:00 PM',
    '10:00 PM',
  ];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(color: Colors.white),
      child: Column(
        children: [
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.keyboard_backspace),
                      onPressed: Navigator.of(context).pop,
                    ),
                    const SizedBox(width: 16),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Son Of Sardaar 2',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'R World R21 Cinema, Sector 21',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * .12,
                  child: const Column(
                    children: [
                      Icon(
                        CupertinoIcons.share_up,
                        color: Colors.grey,
                        size: 18,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Share seat map',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              const SizedBox(width: 16),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Thu',
                    style: TextStyle(color: Colors.grey),
                  ),
                  Text('07 Aug'),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: timeList.length,
                    itemBuilder: (context, index) => GestureDetector(
                      onTap: () => widget.store.selectIndex(index),
                      child: Observer(
                        builder: (_) {
                          return Container(
                            margin: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: index == widget.store.selectedIndex
                                  ? Colors.grey[100]
                                  : Colors.transparent,
                              border: Border.all(
                                color: index == widget.store.selectedIndex
                                    ? Colors.black
                                    : Colors.grey,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Center(
                                child: Text(
                                  timeList[index],
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
