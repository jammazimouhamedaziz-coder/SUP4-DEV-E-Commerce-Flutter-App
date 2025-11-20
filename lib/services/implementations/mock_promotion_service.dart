import 'package:uuid/uuid.dart';
import '../../models/index.dart';
import '../promotion_service.dart';

class MockPromotionService implements PromotionService {
  final List<Promotion> _promotions = [
    Promotion(
      id: '1',
      title: 'Black Friday Sale',
      description: '30% off on all electronics',
      type: PromotionType.percentageDiscount,
      value: 30,
      applicableProductIds: ['1', '2', '3', '4', '5', '6'],
      startDate: DateTime.now().subtract(const Duration(days: 5)),
      endDate: DateTime.now().add(const Duration(days: 10)),
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    ),
    Promotion(
      id: '2',
      title: 'Free Shipping',
      description: r'Free shipping on orders over $50',
      type: PromotionType.freeShipping,
      value: 0,
      applicableProductIds: [],
      startDate: DateTime.now().subtract(const Duration(days: 15)),
      endDate: DateTime.now().add(const Duration(days: 30)),
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 40)),
    ),
    Promotion(
      id: '3',
      title: 'Summer Collection Discount',
      description: '20% off on summer items',
      type: PromotionType.percentageDiscount,
      value: 20,
      applicableProductIds: ['2', '4'],
      startDate: DateTime.now().subtract(const Duration(days: 20)),
      endDate: DateTime.now().add(const Duration(days: 40)),
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 50)),
    ),
  ];

  @override
  Future<List<Promotion>> getAllPromotions() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_promotions);
  }

  @override
  Future<Promotion?> getPromotionById(String promotionId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _promotions.firstWhere((p) => p.id == promotionId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Promotion> createPromotion(Promotion promotion) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final newPromotion = promotion.copyWith(
      id: const Uuid().v4(),
      createdAt: DateTime.now(),
    );
    _promotions.add(newPromotion);
    return newPromotion;
  }

  @override
  Future<Promotion> updatePromotion(Promotion promotion) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _promotions.indexWhere((p) => p.id == promotion.id);
    if (index != -1) {
      _promotions[index] = promotion;
      return promotion;
    }
    throw Exception('Promotion not found');
  }

  @override
  Future<bool> deletePromotion(String promotionId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _promotions.removeWhere((p) => p.id == promotionId);
    return true;
  }

  @override
  Future<List<Promotion>> getValidPromotions() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _promotions.where((p) => p.isValid).toList();
  }

  @override
  Future<List<Promotion>> getPromotionsForProduct(String productId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _promotions
        .where((p) =>
            p.isValid &&
            (p.applicableProductIds.isEmpty ||
                p.applicableProductIds.contains(productId)))
        .toList();
  }
}
