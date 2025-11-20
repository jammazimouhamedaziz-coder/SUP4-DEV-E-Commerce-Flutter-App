import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/index.dart';
import '../services/implementations/mock_promotion_service.dart';
import '../services/promotion_service.dart';

final promotionServiceProvider = Provider<PromotionService>((ref) {
  return MockPromotionService();
});

final promotionsProvider = FutureProvider<List<Promotion>>((ref) async {
  return ref.watch(promotionServiceProvider).getAllPromotions();
});

final validPromotionsProvider = FutureProvider<List<Promotion>>((ref) async {
  return ref.watch(promotionServiceProvider).getValidPromotions();
});

final promotionProvider =
    FutureProvider.family<Promotion?, String>((ref, promotionId) async {
  return ref.watch(promotionServiceProvider).getPromotionById(promotionId);
});

final promotionsForProductProvider =
    FutureProvider.family<List<Promotion>, String>((ref, productId) async {
  return ref.watch(promotionServiceProvider).getPromotionsForProduct(productId);
});
