import 'package:flutter_test/flutter_test.dart';
import 'package:sup4_dev_ecommerce/models/index.dart';
import 'package:sup4_dev_ecommerce/services/implementations/mock_product_service.dart';

void main() {
  group('ProductService Tests', () {
    late MockProductService productService;

    setUp(() {
      productService = MockProductService();
    });

    test('getAllProducts returns all products', () async {
      final products = await productService.getAllProducts();
      expect(products, isNotEmpty);
    });

    test('getProductById returns correct product', () async {
      final products = await productService.getAllProducts();
      final firstProduct = products.first;

      final product = await productService.getProductById(firstProduct.id);
      expect(product, isNotNull);
      expect(product?.id, firstProduct.id);
    });

    test('filterByCategory returns correct products', () async {
      const category = 'Electronics';
      final products = await productService.getAllProducts(
        category: category,
      );

      for (final product in products) {
        expect(product.category.toLowerCase(), category.toLowerCase());
      }
    });

    test('searchByQuery filters products', () async {
      const query = 'iPhone';
      final products = await productService.getAllProducts(
        searchQuery: query,
      );

      for (final product in products) {
        final isMatch = product.name.toLowerCase().contains(query.toLowerCase()) ||
            product.description.toLowerCase().contains(query.toLowerCase());
        expect(isMatch, true);
      }
    });

    test('getFeaturedProducts returns featured items only', () async {
      final products = await productService.getFeaturedProducts();

      for (final product in products) {
        expect(product.isFeatured, true);
      }
    });

    test('updateStock modifies product stock', () async {
      final products = await productService.getAllProducts();
      final product = products.first;

      await productService.updateStock(product.id, 100);

      final updated = await productService.getProductById(product.id);
      expect(updated?.stock, 100);
    });
  });
}
