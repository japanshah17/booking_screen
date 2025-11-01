import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../seat_status.dart';
import '../store/booking_store.dart';

class PipContainer extends StatelessWidget {
  const PipContainer({
    required this.store,
    super.key,
  });

  final BookingStore store;

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) => store.showPip
          ? Positioned(
              top: 10,
              left: 10,
              child: Container(
                width: 120,
                height: 90,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(128, 0, 0, 0),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SizedBox(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      children: [
                        Expanded(
                          child: GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 16,
                              mainAxisSpacing: 1,
                              crossAxisSpacing: 1,
                            ),
                            itemCount: store.seats.platinumSeats.length,
                            itemBuilder: (context, index) {
                              final seat = store.seats.platinumSeats[index];
                              if (seat.id == -1) {
                                return const SizedBox.shrink();
                              }

                              Color seatColor;
                              switch (seat.status) {
                                case SeatStatus.selected:
                                  seatColor = const Color(
                                    0xff5f49f2,
                                  );
                                case SeatStatus.booked:
                                  seatColor = Colors.grey;
                                case SeatStatus.available:
                                  seatColor = Colors.white;
                              }

                              return Container(
                                decoration: BoxDecoration(
                                  color: seatColor,
                                  border: Border.all(
                                    width: 0.5,
                                    color: Colors.black12,
                                  ),
                                  borderRadius: BorderRadius.circular(1),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(
                          height: 60,
                          child: GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 16,
                              mainAxisSpacing: 1,
                              crossAxisSpacing: 1,
                            ),
                            itemCount: store.seats.goldSeats.length,
                            itemBuilder: (context, index) {
                              final seat = store.seats.goldSeats[index];
                              if (seat.id == -1) {
                                return const SizedBox.shrink();
                              }

                              Color seatColor;
                              switch (seat.status) {
                                case SeatStatus.selected:
                                  seatColor = const Color(
                                    0xff5f49f2,
                                  );
                                case SeatStatus.booked:
                                  seatColor = Colors.grey;
                                case SeatStatus.available:
                                  seatColor = Colors.white;
                              }

                              return Container(
                                decoration: BoxDecoration(
                                  color: seatColor,
                                  border: Border.all(
                                    width: 0.5,
                                    color: Colors.black12,
                                  ),
                                  borderRadius: BorderRadius.circular(1),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}
