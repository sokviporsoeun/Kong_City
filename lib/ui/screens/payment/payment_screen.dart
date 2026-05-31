import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../model/booking/booking.dart';
import '../../../model/subscription/subscription.dart';
import '../../states/payment_state.dart';
import '../../theme/theme.dart';
import '../map/view_model.dart/map_view_model.dart';
import 'widgets/payment_summary.dart';
import 'widgets/payment_success.dart';

class PaymentScreen extends StatefulWidget {
  final Booking booking;
  final Subscription? subscription;
  final double amount;

  const PaymentScreen({
    super.key,
    required this.booking,
    this.subscription,
    required this.amount,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  late PaymentState paymentState;

  @override
  void initState() {
    super.initState();
    paymentState = context.read<PaymentState>();
    paymentState.setBooking(widget.booking);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.priBackground,
        leading: IconButton(
          icon: Icon(Icons.close, color: AppColors.label),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'PAYMENT',
          textAlign: TextAlign.center,
          style: AppTextStyles.title.copyWith(
            color: AppColors.label,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: AppColors.label),
            onPressed: () {},
          ),
        ],
      ),
      body: Consumer<PaymentState>(
        builder: (context, paymentState, _) {
          if (paymentState.currentBooking?.status == BookingStatus.paymentCompleted) {
            return PaymentSuccess(
              booking: paymentState.currentBooking!,
              subscription: widget.subscription,
              amount: widget.amount,
            );
          }

          return PaymentSummary(
            booking: widget.booking,
            amount: widget.amount,
            subscription: widget.subscription,
          );
        },
      ),
    );
  }
}