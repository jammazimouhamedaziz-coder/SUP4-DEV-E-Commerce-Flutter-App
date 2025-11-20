import '../models/index.dart';

abstract class OrderService {
  Future<Order> createOrder({
    required String userId,
    required List<CartItem> items,
    required double subtotal,
    required double shippingCost,
    required double discount,
    String? couponCode,
    required String paymentMethod,
  });

  Future<Order?> getOrderById(String orderId);

  Future<List<Order>> getUserOrders(String userId);

  Future<List<Order>> getAllOrders();

  Future<Order> updateOrderStatus(String orderId, OrderStatus status);

  Future<bool> cancelOrder(String orderId);

  Future<Order> updateTrackingNumber(String orderId, String trackingNumber);
}
