import '../models/index.dart';

abstract class PromotionService {
  Future<List<Promotion>> getAllPromotions();

  Future<Promotion?> getPromotionById(String promotionId);

  Future<Promotion> createPromotion(Promotion promotion);

  Future<Promotion> updatePromotion(Promotion promotion);

  Future<bool> deletePromotion(String promotionId);

  Future<List<Promotion>> getValidPromotions();

  Future<List<Promotion>> getPromotionsForProduct(String productId);
}
