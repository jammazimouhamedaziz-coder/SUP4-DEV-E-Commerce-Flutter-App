import 'package:uuid/uuid.dart';
import '../../models/index.dart';
import '../product_service.dart';

class MockProductService implements ProductService {
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'iPhone 15 Pro',
      description: 'Latest Apple smartphone with advanced camera system',
      price: 999.99,
      discountPrice: 899.99,
      category: 'Electronics',
      stock: 50,
      imageUrl: 'https://via.placeholder.com/300?text=iPhone+15',
      rating: 4.5,
      reviewCount: 128,
      isFeatured: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Product(
      id: '2',
      name: 'Samsung Galaxy S24',
      description: 'Powerful Android flagship phone',
      price: 899.99,
      discountPrice: null,
      category: 'Electronics',
      stock: 45,
      imageUrl: 'https://via.placeholder.com/300?text=Galaxy+S24',
      rating: 4.3,
      reviewCount: 95,
      isFeatured: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Product(
      id: '3',
      name: 'Sony WH-1000XM5 Headphones',
      description: 'Premium wireless noise-cancelling headphones',
      price: 399.99,
      discountPrice: 349.99,
      category: 'Audio',
      stock: 75,
      imageUrl: 'https://via.placeholder.com/300?text=Sony+Headphones',
      rating: 4.7,
      reviewCount: 234,
      isFeatured: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Product(
      id: '4',
      name: 'iPad Air 2024',
      description: 'Versatile tablet for work and entertainment',
      price: 599.99,
      discountPrice: 549.99,
      category: 'Electronics',
      stock: 30,
      imageUrl: 'https://via.placeholder.com/300?text=iPad+Air',
      rating: 4.6,
      reviewCount: 156,
      isFeatured: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Product(
      id: '5',
      name: 'MacBook Pro 16"',
      description: 'Powerful laptop for professionals',
      price: 2499.99,
      discountPrice: null,
      category: 'Electronics',
      stock: 20,
      imageUrl: 'https://via.placeholder.com/300?text=MacBook+Pro',
      rating: 4.8,
      reviewCount: 89,
      isFeatured: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Product(
      id: '6',
      name: 'Samsung Smart TV 55"',
      description: '4K Smart TV with HDR support',
      price: 799.99,
      discountPrice: 699.99,
      category: 'Electronics',
      stock: 15,
      imageUrl: 'https://via.placeholder.com/300?text=Smart+TV',
      rating: 4.4,
      reviewCount: 67,
      isFeatured: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];

  @override
  Future<List<Product>> getAllProducts({
    String? category,
    String? searchQuery,
    bool? onlyFeatured,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    var results = List<Product>.from(_products);

    if (category != null && category.isNotEmpty) {
      results = results
          .where((p) => p.category.toLowerCase() == category.toLowerCase())
          .toList();
    }

    if (searchQuery != null && searchQuery.isNotEmpty) {
      results = results
          .where((p) =>
              p.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
              p.description.toLowerCase().contains(searchQuery.toLowerCase()))
          .toList();
    }

    if (onlyFeatured == true) {
      results = results.where((p) => p.isFeatured).toList();
    }

    return results;
  }

  @override
  Future<Product?> getProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Product> createProduct(Product product) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final newProduct = product.copyWith(
      id: const Uuid().v4(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    _products.add(newProduct);
    return newProduct;
  }

  @override
  Future<Product> updateProduct(Product product) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      final updated = product.copyWith(updatedAt: DateTime.now());
      _products[index] = updated;
      return updated;
    }
    throw Exception('Product not found');
  }

  @override
  Future<bool> deleteProduct(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _products.removeWhere((p) => p.id == id);
    return true;
  }

  @override
  Future<List<Product>> getProductsByIds(List<String> ids) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _products.where((p) => ids.contains(p.id)).toList();
  }

  @override
  Future<void> updateStock(String productId, int newStock) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _products.indexWhere((p) => p.id == productId);
    if (index != -1) {
      _products[index] = _products[index].copyWith(stock: newStock);
    }
  }

  @override
  Future<List<Product>> getFeaturedProducts() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _products.where((p) => p.isFeatured).toList();
  }
}
