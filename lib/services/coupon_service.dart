import '../models/index.dart';

abstract class CouponService {
  Future<Coupon?> validateCoupon(String code);

  Future<List<Coupon>> getAllCoupons();

  Future<Coupon> createCoupon(Coupon coupon);

  Future<Coupon> updateCoupon(Coupon coupon);

  Future<bool> deleteCoupon(String couponId);

  Future<double> calculateDiscount({
    required double cartTotal,
    required Coupon coupon,
  });
}
