import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/index.dart';
import '../../widgets/index.dart';
import 'product_details_screen.dart';

class ProductsScreen extends ConsumerWidget {
  const ProductsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(filteredProductsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search and Filter Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Search Field
                TextField(
                  onChanged: (value) {
                    ref
                        .read(productSearchFilterProvider.notifier)
                        .setSearchQuery(value.isEmpty ? null : value);
                  },
                  decoration: InputDecoration(
                    hintText: 'Search products...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        ref
                            .read(productSearchFilterProvider.notifier)
                            .reset();
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Filter Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: const Text('Featured Only'),
                        onSelected: (value) {
                          ref
                              .read(
                                  productSearchFilterProvider.notifier)
                              .setFeaturedOnly(value);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Products Grid
          Expanded(
            child: productsAsync.when(
              loading: () =>
                  const LoadingWidget(message: 'Loading products...'),
              error: (error, stackTrace) => CustomErrorWidget(
                message: error.toString(),
                onRetry: () => ref.refresh(filteredProductsProvider),
              ),
              data: (products) {
                if (products.isEmpty) {
                  return const EmptyStateWidget(
                    title: 'No products found',
                    description:
                        'Try adjusting your search or filter criteria.',
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return ProductCard(
                      id: product.id,
                      name: product.name,
                      imageUrl: product.imageUrl,
                      price: product.price,
                      discountPrice: product.discountPrice,
                      rating: product.rating,
                      reviewCount: product.reviewCount,
                      isFeatured: product.isFeatured,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductDetailsScreen(
                                  productId: product.id,
                                ),
                          ),
                        );
                      },
                      onAddToCart: () {
                        ref
                            .read(cartProvider.notifier)
                            .addToCart(product, 1);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${product.name} added to cart!',
                            ),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
