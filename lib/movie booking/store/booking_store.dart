import 'package:flutter/services.dart';
import 'package:mobx/mobx.dart';

import '../data models/seat_dm.dart';
import '../seat_status.dart';

part 'booking_store.g.dart';

class BookingStore extends _BookingStore with _$BookingStore {}

abstract class _BookingStore with Store {
  @observable
  int selectedIndex = 0;

  @observable
  bool showPip = false;

  @observable
  bool showBottomBar = false;

  @observable
  int totalSelected = 0;

  @observable
  SeatDM seats = SeatDM(
    platinumSeats: ObservableList(),
    goldSeats: ObservableList(),
  );

  @action
  void togglePlatinumSeat(int index) {
    final seat = seats.platinumSeats[index];
    var status = SeatStatus.available;
    if (seat.status == SeatStatus.available) {
      HapticFeedback.selectionClick();
      status = SeatStatus.selected;
    } else if (seat.status == SeatStatus.selected) {
      status = SeatStatus.available;
    }
    seats.platinumSeats[index] = seat.copyWith(status: status);
    updateBottomBarVisibility();
  }

  @action
  void toggleGoldSeat(int index) {
    final seat = seats.goldSeats[index];
    var status = SeatStatus.available;
    if (seat.status == SeatStatus.available) {
      HapticFeedback.selectionClick();
      status = SeatStatus.selected;
    } else if (seat.status == SeatStatus.selected) {
      status = SeatStatus.available;
    }
    seats.goldSeats[index] = seat.copyWith(status: status);
    updateBottomBarVisibility();
  }

  @action
  Future<void> selectIndex(int index) async => selectedIndex = index;

  @action
  Future<void> toggleShowPip({required bool value}) async => showPip = value;

  @action
  void updateBottomBarVisibility() {
    totalSelected = seats.platinumSeats
            .where((s) => s.status == SeatStatus.selected)
            .length +
        seats.goldSeats.where((s) => s.status == SeatStatus.selected).length;

    showBottomBar = totalSelected > 0;
  }
}
