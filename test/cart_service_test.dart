import 'package:flutter_test/flutter_test.dart';
import 'package:sup4_dev_ecommerce/models/index.dart';
import 'package:sup4_dev_ecommerce/services/implementations/mock_cart_service.dart';
import 'package:sup4_dev_ecommerce/services/implementations/mock_product_service.dart';

void main() {
  group('CartService Tests', () {
    late MockCartService cartService;
    late MockProductService productService;
    late Product testProduct;

    setUp(() async {
      cartService = MockCartService();
      productService = MockProductService();
      final products = await productService.getAllProducts();
      testProduct = products.first;
    });

    test('Cart starts empty', () async {
      final cart = await cartService.getCart();
      expect(cart, isEmpty);
    });

    test('addToCart adds item to cart', () async {
      final cartItem = CartItem(
        id: '1',
        product: testProduct,
        quantity: 1,
      );

      await cartService.addToCart(cartItem);
      final cart = await cartService.getCart();

      expect(cart, isNotEmpty);
      expect(cart.first.product.id, testProduct.id);
    });

    test('removeFromCart removes item', () async {
      final cartItem = CartItem(
        id: '1',
        product: testProduct,
        quantity: 1,
      );

      await cartService.addToCart(cartItem);
      await cartService.removeFromCart(cartItem.id);
      final cart = await cartService.getCart();

      expect(cart, isEmpty);
    });

    test('updateQuantity changes item quantity', () async {
      final cartItem = CartItem(
        id: '1',
        product: testProduct,
        quantity: 1,
      );

      await cartService.addToCart(cartItem);
      await cartService.updateQuantity('1', 5);
      final cart = await cartService.getCart();

      expect(cart.first.quantity, 5);
    });

    test('getCartTotal calculates correct total', () async {
      final cartItem = CartItem(
        id: '1',
        product: testProduct,
        quantity: 2,
      );

      await cartService.addToCart(cartItem);
      final total = await cartService.getCartTotal();

      expect(total, testProduct.finalPrice * 2);
    });

    test('clearCart empties the cart', () async {
      final cartItem = CartItem(
        id: '1',
        product: testProduct,
        quantity: 1,
      );

      await cartService.addToCart(cartItem);
      await cartService.clearCart();
      final cart = await cartService.getCart();

      expect(cart, isEmpty);
    });
  });
}
