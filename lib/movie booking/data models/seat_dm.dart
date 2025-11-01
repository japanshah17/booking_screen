
import '../seat_status.dart';

class SeatDM {
  SeatDM({
    required this.platinumSeats,
    required this.goldSeats,
  });
  final List<Seat> platinumSeats;
  final List<Seat> goldSeats;
}

class Seat {
  Seat({required this.id, this.status = SeatStatus.available});
  final int id;
  SeatStatus status;

  Seat copyWith({
    int? id,
    SeatStatus? status,
  }) {
    return Seat(
      id: id ?? this.id,
      status: status ?? this.status,
    );
  }
}
