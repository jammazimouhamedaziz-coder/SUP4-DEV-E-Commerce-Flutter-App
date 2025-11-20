import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/index.dart';
import '../services/implementations/mock_product_service.dart';
import '../services/product_service.dart';

final productServiceProvider = Provider<ProductService>((ref) {
  return MockProductService();
});

final productsProvider = FutureProvider<List<Product>>((ref) async {
  return ref.watch(productServiceProvider).getAllProducts();
});

final productsByCategoryProvider =
    FutureProvider.family<List<Product>, String>((ref, category) async {
  return ref.watch(productServiceProvider).getAllProducts(category: category);
});

final productsBySearchProvider =
    FutureProvider.family<List<Product>, String>((ref, query) async {
  return ref.watch(productServiceProvider).getAllProducts(searchQuery: query);
});

final featuredProductsProvider = FutureProvider<List<Product>>((ref) async {
  return ref.watch(productServiceProvider).getFeaturedProducts();
});

final productProvider = FutureProvider.family<Product?, String>((ref, id) async {
  return ref.watch(productServiceProvider).getProductById(id);
});

final productSearchFilterProvider =
    StateNotifierProvider<ProductSearchFilter, ProductSearchState>((ref) {
  return ProductSearchFilter();
});

class ProductSearchState {
  final String? category;
  final String? searchQuery;
  final bool onlyFeatured;

  ProductSearchState({
    this.category,
    this.searchQuery,
    this.onlyFeatured = false,
  });

  ProductSearchState copyWith({
    String? category,
    String? searchQuery,
    bool? onlyFeatured,
  }) {
    return ProductSearchState(
      category: category ?? this.category,
      searchQuery: searchQuery ?? this.searchQuery,
      onlyFeatured: onlyFeatured ?? this.onlyFeatured,
    );
  }
}

class ProductSearchFilter extends StateNotifier<ProductSearchState> {
  ProductSearchFilter() : super(ProductSearchState());

  void setCategory(String? category) {
    state = state.copyWith(category: category);
  }

  void setSearchQuery(String? query) {
    state = state.copyWith(searchQuery: query);
  }

  void setFeaturedOnly(bool value) {
    state = state.copyWith(onlyFeatured: value);
  }

  void reset() {
    state = ProductSearchState();
  }
}

final filteredProductsProvider = FutureProvider<List<Product>>((ref) async {
  final filter = ref.watch(productSearchFilterProvider);
  return ref.watch(productServiceProvider).getAllProducts(
        category: filter.category,
        searchQuery: filter.searchQuery,
        onlyFeatured: filter.onlyFeatured ? true : null,
      );
});
