import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import 'data models/seat_dm.dart';
import 'store/booking_store.dart';
import 'widgets/bottom_bar.dart';
import 'widgets/pip_container.dart';
import 'widgets/price_row.dart';
import 'widgets/screen_header.dart';
import 'widgets/seat.dart';
import 'widgets/seat_legend.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final TransformationController controller = TransformationController();
  final ScrollController scrollController = ScrollController();
  late BookingStore store;

  void onInteractionUpdate() {
    if (!store.showPip) {
      store.toggleShowPip(value: true);
    }
  }

  @override
  void initState() {
    super.initState();
    controller.addListener(onInteractionUpdate);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.position.isScrollingNotifier.addListener(() {
          final isScrolling =
              scrollController.position.isScrollingNotifier.value;
          store.toggleShowPip(value: isScrolling);
        });
      }
    });
    store = BookingStore();
    final platinumRow = [
      Seat(id: -1),
      Seat(id: 1),
      Seat(id: 2),
      Seat(id: 3),
      Seat(id: 4),
      Seat(id: 5),
      Seat(id: 6),
      Seat(id: 7),
      Seat(id: 8),
      Seat(id: 9),
      Seat(id: 10),
      Seat(id: 11),
      Seat(id: 12),
      Seat(id: 13),
      Seat(id: -1),
    ];
    store.seats.platinumSeats.addAll(platinumRow);

    final goldRow = [
      Seat(id: 1),
      Seat(id: 2),
      Seat(id: 3),
      Seat(id: 4),
      Seat(id: 5),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 6),
      Seat(id: 7),
      Seat(id: 8),
      Seat(id: 9),
      Seat(id: 10),
      Seat(id: 11),
      Seat(id: 12),
      Seat(id: 13),
      Seat(id: 14),
      Seat(id: 1),
      Seat(id: 2),
      Seat(id: 3),
      Seat(id: 4),
      Seat(id: 5),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 6),
      Seat(id: 7),
      Seat(id: 8),
      Seat(id: 9),
      Seat(id: 10),
      Seat(id: 11),
      Seat(id: 12),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 1),
      Seat(id: 2),
      Seat(id: 3),
      Seat(id: 4),
      Seat(id: 5),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 6),
      Seat(id: 7),
      Seat(id: 8),
      Seat(id: 9),
      Seat(id: 10),
      Seat(id: 11),
      Seat(id: 12),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 1),
      Seat(id: 2),
      Seat(id: 3),
      Seat(id: 4),
      Seat(id: 5),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 6),
      Seat(id: 7),
      Seat(id: 8),
      Seat(id: 9),
      Seat(id: 10),
      Seat(id: 11),
      Seat(id: 12),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 1),
      Seat(id: 2),
      Seat(id: 3),
      Seat(id: 4),
      Seat(id: 5),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 6),
      Seat(id: 7),
      Seat(id: 8),
      Seat(id: 9),
      Seat(id: 10),
      Seat(id: 11),
      Seat(id: 12),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 1),
      Seat(id: 2),
      Seat(id: 3),
      Seat(id: 4),
      Seat(id: 5),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 6),
      Seat(id: 7),
      Seat(id: 8),
      Seat(id: 9),
      Seat(id: 10),
      Seat(id: 11),
      Seat(id: 12),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 1),
      Seat(id: 2),
      Seat(id: 3),
      Seat(id: 4),
      Seat(id: 5),
      Seat(id: -1),
      Seat(id: -1),
      Seat(id: 6),
      Seat(id: 7),
      Seat(id: 8),
      Seat(id: 9),
      Seat(id: 10),
      Seat(id: 11),
      Seat(id: 12),
      Seat(id: 13),
      Seat(id: 14),
    ];
    store.seats.goldSeats.addAll(goldRow);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f0fb),
      appBar: ScreenHeader(store: store),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: InteractiveViewer(
                  transformationController: controller,
                  minScale: 0.5,
                  maxScale: 2,
                  onInteractionEnd: (details) =>
                      store.toggleShowPip(value: false),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          SingleChildScrollView(
                            controller: scrollController,
                            scrollDirection: Axis.horizontal,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 30),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Observer(
                                    builder: (_) => Table(
                                      defaultColumnWidth:
                                          const FixedColumnWidth(30),
                                      children: [
                                        TableRow(
                                          children: store.seats.platinumSeats
                                              .map((platinumSeat) {
                                            return platinumSeat.id == -1
                                                ? const SizedBox.shrink()
                                                : SeatWidget(
                                                    seat: platinumSeat,
                                                    onTap: () {
                                                      final index = store
                                                          .seats.platinumSeats
                                                          .indexOf(
                                                        platinumSeat,
                                                      );
                                                      store.togglePlatinumSeat(
                                                        index,
                                                      );
                                                    },
                                                  );
                                          }).toList(),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                  Observer(
                                    builder: (_) => Table(
                                      defaultColumnWidth:
                                          const FixedColumnWidth(30),
                                      children: buildGoldSeatsTableRows(
                                        store.seats.goldSeats,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            top: 10,
                            left: MediaQuery.of(context).size.width * .35,
                            child: const PriceRow(
                              text: r'PL : $140',
                            ),
                          ),
                          Positioned(
                            top: 74,
                            left: MediaQuery.of(context).size.width * .35,
                            child: const PriceRow(
                              text: r'GO : $120',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 60),
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(60),
                            bottomLeft: Radius.circular(60),
                          ),
                          color: Color(0xff5f49f2),
                        ),
                        height: 30,
                        width: MediaQuery.of(context).size.width * .8,
                      ),
                    ],
                  ),
                ),
              ),
              const SeatLegend(),
            ],
          ),
          BottomBar(store: store),
          PipContainer(store: store),
        ],
      ),
    );
  }

  List<TableRow> buildGoldSeatsTableRows(List<Seat> goldSeats) {
    const seatsPerRow = 16;
    final rows = <TableRow>[];
    for (var i = 0; i < goldSeats.length; i += seatsPerRow) {
      final rowSeats = goldSeats.skip(i).take(seatsPerRow).toList();
      rows.add(
        TableRow(
          children: rowSeats.map((goldSeat) {
            return goldSeat.id == -1
                ? const SizedBox.shrink()
                : SeatWidget(
                    seat: goldSeat,
                    onTap: () {
                      final index = goldSeats.indexOf(goldSeat);
                      store.toggleGoldSeat(index);
                    },
                  );
          }).toList(),
        ),
      );
    }
    return rows;
  }
}
