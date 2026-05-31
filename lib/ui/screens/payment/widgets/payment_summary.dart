import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../model/booking/booking.dart';
import '../../../../model/subscription/subscription.dart';
import '../../../states/payment_state.dart';
import '../../../theme/theme.dart';

class PaymentSummary extends StatefulWidget {
  final Booking booking;
  final double amount;
  final Subscription? subscription;

  const PaymentSummary({
    super.key,
    required this.booking,
    required this.amount,
    this.subscription,
  });

  @override
  State<PaymentSummary> createState() => _PaymentSummaryState();
}

class _PaymentSummaryState extends State<PaymentSummary> {
  String? selectedCard;

  @override
  Widget build(BuildContext context) {
    PaymentState paymentState = context.watch<PaymentState>();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pass selection section
            Text(
              'Select your preferred way to ride',
              style: AppTextStyles.body.copyWith(
                color: AppColors.label,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 15),
            _buildPassOption(
              title: 'Single Ticket',
              price: '\$${widget.amount.toStringAsFixed(2)}',
              subtitle: 'per 30 min',
              features: [
                'Pay as you go',
                'Standard bike access',
                '\$1.00 unlock fee applies',
              ],
            ),
            const SizedBox(height: 30),

            // Payment summary section
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColors.priBackground,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.disabled,
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.credit_card,
                        color: AppColors.darkGreen,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Payment Summary',
                        style: AppTextStyles.body.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.label,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildSummaryRow('Single Ticket', '\$${widget.amount.toStringAsFixed(2)}'),
                  const SizedBox(height: 10),
                  _buildSummaryRow('Tax (incl.)', '\$0.00'),
                  const SizedBox(height: 15),
                  Divider(color: AppColors.disabled),
                  const SizedBox(height: 15),
                  _buildSummaryRow(
                    'Total Due',
                    '\$${widget.amount.toStringAsFixed(2)}',
                    isTotal: true,
                  ),
                  const SizedBox(height: 20),
                  _buildCardSelector(),
                  const SizedBox(height: 20),
                  _buildPayButton(context, paymentState),
                  const SizedBox(height: 15),
                  Text(
                    'By clicking "Pay Now", you agree to our Terms of Service and Privacy Policy. Subscriptions renew automatically.',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.subText,
                      fontSize: 11,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPassOption({
    required String title,
    required String price,
    required String subtitle,
    required List<String> features,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.priBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.darkGreen,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppTextStyles.body.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.label,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price,
                    style: AppTextStyles.body.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.label,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.subText,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          ...features.map((feature) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.darkGreen, width: 2),
                  ),
                  child: Center(
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.darkGreen,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  feature,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.label,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.body.copyWith(
            color: isTotal ? AppColors.label : AppColors.subText,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.body.copyWith(
            color: isTotal ? AppColors.label : AppColors.subText,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildCardSelector() {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCard = selectedCard == null ? 'ABA' : null;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.priBackground,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.disabled,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 25,
              decoration: BoxDecoration(
                color: Color(0xFF1F3A93),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Text(
                  'ABA',
                  style: AppTextStyles.body.copyWith(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '•••• 4242',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.label,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                Text(
                  'EXPIRES 12/26',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.subText,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              'Edit',
              style: AppTextStyles.body.copyWith(
                color: AppColors.darkGreen,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPayButton(BuildContext context, PaymentState paymentState) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: paymentState.isProcessing
            ? null
            : () async {
                bool success = await paymentState.processPayment(widget.booking);
                if (!success && mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(paymentState.error ?? 'Payment failed')),
                  );
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkGreen,
          disabledBackgroundColor: AppColors.disabled,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: paymentState.isProcessing
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Pay Now',
                    style: AppTextStyles.body.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                ],
              ),
      ),
    );
  }
}