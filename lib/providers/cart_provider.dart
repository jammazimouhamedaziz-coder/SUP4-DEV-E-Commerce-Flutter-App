import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/index.dart';
import '../services/implementations/mock_cart_service.dart';
import '../services/cart_service.dart';

final cartServiceProvider = Provider<CartService>((ref) {
  return MockCartService();
});

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier(ref.watch(cartServiceProvider));
});

class CartNotifier extends StateNotifier<List<CartItem>> {
  final CartService _cartService;

  CartNotifier(this._cartService) : super([]) {
    _loadCart();
  }

  Future<void> _loadCart() async {
    state = await _cartService.getCart();
  }

  Future<void> addToCart(Product product, int quantity) async {
    final cartItem = CartItem(
      id: const Uuid().v4(),
      product: product,
      quantity: quantity,
    );
    await _cartService.addToCart(cartItem);
    state = await _cartService.getCart();
  }

  Future<void> removeFromCart(String cartItemId) async {
    await _cartService.removeFromCart(cartItemId);
    state = await _cartService.getCart();
  }

  Future<void> updateQuantity(String cartItemId, int quantity) async {
    await _cartService.updateQuantity(cartItemId, quantity);
    state = await _cartService.getCart();
  }

  Future<void> clearCart() async {
    await _cartService.clearCart();
    state = [];
  }

  double getCartTotal() {
    return state.fold(0, (sum, item) => sum + item.totalPrice);
  }

  int getCartItemCount() {
    return state.fold(0, (sum, item) => sum + item.quantity);
  }
}

final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.totalPrice);
});

final cartItemCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.quantity);
});

final hasItemInCartProvider =
    Provider.family<bool, String>((ref, productId) {
  final cart = ref.watch(cartProvider);
  return cart.any((item) => item.product.id == productId);
});

final cartItemQuantityProvider =
    Provider.family<int, String>((ref, productId) {
  final cart = ref.watch(cartProvider);
  final item = cart.firstWhere(
    (item) => item.product.id == productId,
    orElse: () => CartItem(
      id: '',
      product: Product(
        id: '',
        name: '',
        description: '',
        price: 0,
        category: '',
        stock: 0,
        imageUrl: '',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      quantity: 0,
    ),
  );
  return item.quantity;
});
