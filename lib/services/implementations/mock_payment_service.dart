import 'package:uuid/uuid.dart';
import '../../models/index.dart';
import '../payment_service.dart';

class MockPaymentService implements PaymentService {
  final Map<String, String> _paymentStatus = {};

  @override
  Future<bool> processPayment({
    required String orderId,
    required double amount,
    required String paymentMethod,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    // Simulate payment processing
    if (amount > 0) {
      _paymentStatus[orderId] = 'completed';
      return true;
    }
    
    return false;
  }

  @override
  Future<bool> validatePaymentDetails({
    required String cardNumber,
    required String cardholderName,
    required String expiryDate,
    required String cvv,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Basic validation
    return cardNumber.replaceAll(' ', '').length == 16 &&
        cardholderName.isNotEmpty &&
        expiryDate.isNotEmpty &&
        cvv.length == 3;
  }

  @override
  Future<String> getPaymentStatus(String orderId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _paymentStatus[orderId] ?? 'pending';
  }

  @override
  Future<bool> refundPayment(String orderId) async {
    await Future.delayed(const Duration(seconds: 1));
    _paymentStatus[orderId] = 'refunded';
    return true;
  }
}
