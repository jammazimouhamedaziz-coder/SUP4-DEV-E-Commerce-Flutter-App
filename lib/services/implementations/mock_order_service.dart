import 'package:uuid/uuid.dart';
import '../../models/index.dart';
import '../order_service.dart';

class MockOrderService implements OrderService {
  final List<Order> _orders = [
    Order(
      id: '1',
      userId: 'user_123',
      items: [],
      subtotal: 1299.97,
      shippingCost: 15.00,
      discount: 129.99,
      totalAmount: 1184.98,
      status: OrderStatus.delivered,
      couponCode: 'WELCOME10',
      paymentMethod: 'Credit Card',
      isPaid: true,
      trackingNumber: 'TRACK123456789',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      deliveredAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Order(
      id: '2',
      userId: 'user_123',
      items: [],
      subtotal: 399.99,
      shippingCost: 10.00,
      discount: 39.99,
      totalAmount: 370.00,
      status: OrderStatus.shipped,
      couponCode: null,
      paymentMethod: 'PayPal',
      isPaid: true,
      trackingNumber: 'TRACK987654321',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      deliveredAt: null,
    ),
  ];

  @override
  Future<Order> createOrder({
    required String userId,
    required List<CartItem> items,
    required double subtotal,
    required double shippingCost,
    required double discount,
    String? couponCode,
    required String paymentMethod,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final newOrder = Order(
      id: const Uuid().v4(),
      userId: userId,
      items: items,
      subtotal: subtotal,
      shippingCost: shippingCost,
      discount: discount,
      totalAmount: subtotal + shippingCost - discount,
      status: OrderStatus.pending,
      couponCode: couponCode,
      paymentMethod: paymentMethod,
      isPaid: false,
      trackingNumber: null,
      createdAt: DateTime.now(),
      deliveredAt: null,
    );
    
    _orders.add(newOrder);
    return newOrder;
  }

  @override
  Future<Order?> getOrderById(String orderId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _orders.firstWhere((o) => o.id == orderId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Order>> getUserOrders(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _orders.where((o) => o.userId == userId).toList();
  }

  @override
  Future<List<Order>> getAllOrders() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_orders);
  }

  @override
  Future<Order> updateOrderStatus(String orderId, OrderStatus status) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      final updatedOrder = _orders[index].copyWith(status: status);
      _orders[index] = updatedOrder;
      return updatedOrder;
    }
    throw Exception('Order not found');
  }

  @override
  Future<bool> cancelOrder(String orderId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1 && _orders[index].canBeCancelled) {
      final cancelled =
          _orders[index].copyWith(status: OrderStatus.cancelled);
      _orders[index] = cancelled;
      return true;
    }
    return false;
  }

  @override
  Future<Order> updateTrackingNumber(String orderId, String trackingNumber) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      final updated = _orders[index].copyWith(trackingNumber: trackingNumber);
      _orders[index] = updated;
      return updated;
    }
    throw Exception('Order not found');
  }
}
