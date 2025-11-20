import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/index.dart';
import '../services/implementations/mock_coupon_service.dart';
import '../services/coupon_service.dart';

final couponServiceProvider = Provider<CouponService>((ref) {
  return MockCouponService();
});

final couponsProvider = FutureProvider<List<Coupon>>((ref) async {
  return ref.watch(couponServiceProvider).getAllCoupons();
});

final couponProvider = FutureProvider.family<Coupon?, String>((ref, code) async {
  return ref.watch(couponServiceProvider).validateCoupon(code);
});

final appliedCouponProvider =
    StateNotifierProvider<AppliedCouponNotifier, Coupon?>((ref) {
  return AppliedCouponNotifier(ref.watch(couponServiceProvider));
});

class AppliedCouponNotifier extends StateNotifier<Coupon?> {
  final CouponService _couponService;

  AppliedCouponNotifier(this._couponService) : super(null);

  Future<bool> applyCoupon(String code) async {
    final coupon = await _couponService.validateCoupon(code);
    if (coupon != null) {
      state = coupon;
      return true;
    }
    return false;
  }

  void removeCoupon() {
    state = null;
  }

  Future<double> calculateDiscount(double cartTotal) async {
    if (state == null) return 0;
    return await _couponService.calculateDiscount(
      cartTotal: cartTotal,
      coupon: state!,
    );
  }
}

final couponDiscountProvider =
    FutureProvider.family<double, double>((ref, cartTotal) async {
  final coupon = ref.watch(appliedCouponProvider);
  if (coupon == null) return 0;
  return await ref.watch(couponServiceProvider).calculateDiscount(
        cartTotal: cartTotal,
        coupon: coupon,
      );
});
