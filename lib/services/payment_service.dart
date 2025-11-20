abstract class PaymentService {
  Future<bool> processPayment({
    required String orderId,
    required double amount,
    required String paymentMethod,
  });

  Future<bool> validatePaymentDetails({
    required String cardNumber,
    required String cardholderName,
    required String expiryDate,
    required String cvv,
  });

  Future<String> getPaymentStatus(String orderId);

  Future<bool> refundPayment(String orderId);
}
