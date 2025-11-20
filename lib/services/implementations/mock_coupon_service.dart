import 'package:uuid/uuid.dart';
import '../../models/index.dart';
import '../coupon_service.dart';

class MockCouponService implements CouponService {
  final List<Coupon> _coupons = [
    Coupon(
      id: '1',
      code: 'WELCOME10',
      description: '10% discount on first purchase',
      discountAmount: 0,
      discountPercentage: 10,
      minPurchaseAmount: 50,
      maxUsageCount: 1000,
      currentUsageCount: 234,
      expiryDate: DateTime.now().add(const Duration(days: 90)),
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    ),
    Coupon(
      id: '2',
      code: 'SAVE20',
      description: r'$20 off on purchases over $100',
      discountAmount: 20,
      discountPercentage: null,
      minPurchaseAmount: 100,
      maxUsageCount: 500,
      currentUsageCount: 156,
      expiryDate: DateTime.now().add(const Duration(days: 60)),
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
    ),
    Coupon(
      id: '3',
      code: 'SUMMER25',
      description: '25% off summer collection',
      discountAmount: 0,
      discountPercentage: 25,
      minPurchaseAmount: null,
      maxUsageCount: 300,
      currentUsageCount: 50,
      expiryDate: DateTime.now().add(const Duration(days: 45)),
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
    ),
  ];

  @override
  Future<Coupon?> validateCoupon(String code) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final coupon =
          _coupons.firstWhere((c) => c.code.toUpperCase() == code.toUpperCase());
      return coupon.isValid ? coupon : null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Coupon>> getAllCoupons() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_coupons);
  }

  @override
  Future<Coupon> createCoupon(Coupon coupon) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final newCoupon = coupon.copyWith(
      id: const Uuid().v4(),
      createdAt: DateTime.now(),
    );
    _coupons.add(newCoupon);
    return newCoupon;
  }

  @override
  Future<Coupon> updateCoupon(Coupon coupon) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _coupons.indexWhere((c) => c.id == coupon.id);
    if (index != -1) {
      _coupons[index] = coupon;
      return coupon;
    }
    throw Exception('Coupon not found');
  }

  @override
  Future<bool> deleteCoupon(String couponId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _coupons.removeWhere((c) => c.id == couponId);
    return true;
  }

  @override
  Future<double> calculateDiscount({
    required double cartTotal,
    required Coupon coupon,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (!coupon.isValid) return 0;

    if (coupon.minPurchaseAmount != null &&
        cartTotal < coupon.minPurchaseAmount!) {
      return 0;
    }

    if (coupon.discountPercentage != null) {
      return (cartTotal * coupon.discountPercentage!) / 100;
    }

    return coupon.discountAmount;
  }
}
