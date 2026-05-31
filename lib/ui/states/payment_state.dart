import 'package:flutter/material.dart';
import '../../model/booking/booking.dart';

class PaymentState extends ChangeNotifier {
  Booking? _currentBooking;
  bool _isProcessing = false;
  String? _error;

  Booking? get currentBooking => _currentBooking;
  bool get isProcessing => _isProcessing;
  String? get error => _error;

  void setBooking(Booking booking) {
    _currentBooking = booking;
    _error = null;
    notifyListeners();
  }

  Future<bool> processPayment(Booking booking) async {
    _isProcessing = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate payment processing delay
      await Future.delayed(const Duration(seconds: 2));
      
      // Update booking status to paymentCompleted
      _currentBooking = booking.copyWith(
        status: BookingStatus.paymentCompleted,
        slotNumber: booking.bikeId, // Use bike ID as slot number
        pickupDeadline: DateTime.now().add(const Duration(minutes: 15)),
      );
      
      _isProcessing = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isProcessing = false;
      notifyListeners();
      return false;
    }
  }

  void clearPayment() {
    _currentBooking = null;
    _error = null;
    _isProcessing = false;
    notifyListeners();
  }
}