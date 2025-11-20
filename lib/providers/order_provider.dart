import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/index.dart';
import '../services/implementations/mock_order_service.dart';
import '../services/order_service.dart';

final orderServiceProvider = Provider<OrderService>((ref) {
  return MockOrderService();
});

final ordersProvider = StateNotifierProvider<OrdersNotifier, List<Order>>((ref) {
  return OrdersNotifier(ref.watch(orderServiceProvider));
});

class OrdersNotifier extends StateNotifier<List<Order>> {
  final OrderService _orderService;

  OrdersNotifier(this._orderService) : super([]);

  Future<void> loadOrders(String userId) async {
    state = await _orderService.getUserOrders(userId);
  }

  Future<Order> createOrder({
    required String userId,
    required List<CartItem> items,
    required double subtotal,
    required double shippingCost,
    required double discount,
    String? couponCode,
    required String paymentMethod,
  }) async {
    final order = await _orderService.createOrder(
      userId: userId,
      items: items,
      subtotal: subtotal,
      shippingCost: shippingCost,
      discount: discount,
      couponCode: couponCode,
      paymentMethod: paymentMethod,
    );
    state = [...state, order];
    return order;
  }

  Future<void> updateOrderStatus(String orderId, OrderStatus status) async {
    await _orderService.updateOrderStatus(orderId, status);
    state = [
      for (final order in state)
        if (order.id == orderId) order.copyWith(status: status) else order
    ];
  }

  Future<bool> cancelOrder(String orderId) async {
    final result = await _orderService.cancelOrder(orderId);
    if (result) {
      state = [
        for (final order in state)
          if (order.id == orderId)
            order.copyWith(status: OrderStatus.cancelled)
          else
            order
      ];
    }
    return result;
  }

  Future<void> updateTrackingNumber(String orderId, String trackingNumber) async {
    await _orderService.updateTrackingNumber(orderId, trackingNumber);
    state = [
      for (final order in state)
        if (order.id == orderId)
          order.copyWith(trackingNumber: trackingNumber)
        else
          order
    ];
  }
}

final orderProvider = FutureProvider.family<Order?, String>((ref, orderId) async {
  return ref.watch(orderServiceProvider).getOrderById(orderId);
});

final userOrdersProvider =
    FutureProvider.family<List<Order>, String>((ref, userId) async {
  return ref.watch(orderServiceProvider).getUserOrders(userId);
});

final allOrdersProvider = FutureProvider<List<Order>>((ref) async {
  return ref.watch(orderServiceProvider).getAllOrders();
});
