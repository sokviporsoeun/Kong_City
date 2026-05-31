enum BookingStatus { pending, paymentCompleted, pickedUp, completed, cancelled }
enum PaymentType { creditCard, debitCard, wallet, subscription }

class Booking {
  final String stationId;
  final String bikeId;
  final DateTime dateTime;
  final PaymentType paymentType;
  final BookingStatus status;
  final double? amount;
  final String? slotNumber;
  final DateTime? pickupDeadline;

  Booking({
    required this.stationId,
    required this.bikeId,
    required this.dateTime,
    required this.paymentType,
    this.status = BookingStatus.pending,
    this.amount,
    this.slotNumber,
    this.pickupDeadline,
  });

  Booking copyWith({
    String? stationId,
    String? bikeId,
    DateTime? dateTime,
    PaymentType? paymentType,
    BookingStatus? status,
    double? amount,
    String? slotNumber,
    DateTime? pickupDeadline,
  }) {
    return Booking(
      stationId: stationId ?? this.stationId,
      bikeId: bikeId ?? this.bikeId,
      dateTime: dateTime ?? this.dateTime,
      paymentType: paymentType ?? this.paymentType,
      status: status ?? this.status,
      amount: amount ?? this.amount,
      slotNumber: slotNumber ?? this.slotNumber,
      pickupDeadline: pickupDeadline ?? this.pickupDeadline,
    );
  }
}
