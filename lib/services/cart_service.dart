import '../models/index.dart';

abstract class CartService {
  Future<List<CartItem>> getCart();

  Future<void> addToCart(CartItem item);

  Future<void> removeFromCart(String cartItemId);

  Future<void> updateQuantity(String cartItemId, int newQuantity);

  Future<void> clearCart();

  Future<double> getCartTotal();

  Future<void> saveCart(List<CartItem> items);
}
