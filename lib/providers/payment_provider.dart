import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/index.dart';
import '../services/implementations/mock_payment_service.dart';
import '../services/payment_service.dart';

final paymentServiceProvider = Provider<PaymentService>((ref) {
  return MockPaymentService();
});

final paymentStatusProvider =
    FutureProvider.family<String, String>((ref, orderId) async {
  return ref.watch(paymentServiceProvider).getPaymentStatus(orderId);
});

class PaymentDetails {
  final String cardNumber;
  final String cardholderName;
  final String expiryDate;
  final String cvv;

  PaymentDetails({
    required this.cardNumber,
    required this.cardholderName,
    required this.expiryDate,
    required this.cvv,
  });
}

final paymentDetailsProvider =
    StateNotifierProvider<PaymentDetailsNotifier, PaymentDetails?>((ref) {
  return PaymentDetailsNotifier();
});

class PaymentDetailsNotifier extends StateNotifier<PaymentDetails?> {
  PaymentDetailsNotifier() : super(null);

  void setPaymentDetails(PaymentDetails details) {
    state = details;
  }

  void clearPaymentDetails() {
    state = null;
  }
}

final validatePaymentProvider =
    FutureProvider.family<bool, PaymentDetails>((ref, details) async {
  return ref.watch(paymentServiceProvider).validatePaymentDetails(
        cardNumber: details.cardNumber,
        cardholderName: details.cardholderName,
        expiryDate: details.expiryDate,
        cvv: details.cvv,
      );
});
