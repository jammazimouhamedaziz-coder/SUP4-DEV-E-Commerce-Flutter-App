import 'package:uuid/uuid.dart';
import '../../models/index.dart';
import '../cart_service.dart';

class MockCartService implements CartService {
  final List<CartItem> _cartItems = [];

  @override
  Future<List<CartItem>> getCart() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_cartItems);
  }

  @override
  Future<void> addToCart(CartItem item) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final existingIndex =
        _cartItems.indexWhere((ci) => ci.product.id == item.product.id);

    if (existingIndex != -1) {
      final existing = _cartItems[existingIndex];
      _cartItems[existingIndex] = existing.copyWith(
        quantity: existing.quantity + item.quantity,
      );
    } else {
      _cartItems.add(item);
    }
  }

  @override
  Future<void> removeFromCart(String cartItemId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _cartItems.removeWhere((ci) => ci.id == cartItemId);
  }

  @override
  Future<void> updateQuantity(String cartItemId, int newQuantity) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _cartItems.indexWhere((ci) => ci.id == cartItemId);
    if (index != -1) {
      if (newQuantity <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = _cartItems[index].copyWith(quantity: newQuantity);
      }
    }
  }

  @override
  Future<void> clearCart() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _cartItems.clear();
  }

  @override
  Future<double> getCartTotal() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _cartItems.fold<double>(
      0,
      (sum, item) => sum + item.totalPrice,
    );
  }

  @override
  Future<void> saveCart(List<CartItem> items) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _cartItems.clear();
    _cartItems.addAll(items);
  }
}
