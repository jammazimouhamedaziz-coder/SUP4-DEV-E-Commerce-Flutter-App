import '../models/index.dart';

abstract class ProductService {
  Future<List<Product>> getAllProducts({
    String? category,
    String? searchQuery,
    bool? onlyFeatured,
  });

  Future<Product?> getProductById(String id);

  Future<Product> createProduct(Product product);

  Future<Product> updateProduct(Product product);

  Future<bool> deleteProduct(String id);

  Future<List<Product>> getProductsByIds(List<String> ids);

  Future<void> updateStock(String productId, int newStock);

  Future<List<Product>> getFeaturedProducts();
}
