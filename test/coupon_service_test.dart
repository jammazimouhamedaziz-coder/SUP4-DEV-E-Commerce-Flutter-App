import 'package:flutter_test/flutter_test.dart';
import 'package:sup4_dev_ecommerce/models/index.dart';
import 'package:sup4_dev_ecommerce/services/implementations/mock_coupon_service.dart';

void main() {
  group('CouponService Tests', () {
    late MockCouponService couponService;

    setUp(() {
      couponService = MockCouponService();
    });

    test('getAllCoupons returns list of coupons', () async {
      final coupons = await couponService.getAllCoupons();
      expect(coupons, isNotEmpty);
    });

    test('validateCoupon returns coupon for valid code', () async {
      final coupon = await couponService.validateCoupon('WELCOME10');
      expect(coupon, isNotNull);
      expect(coupon?.code, 'WELCOME10');
    });

    test('validateCoupon returns null for invalid code', () async {
      final coupon = await couponService.validateCoupon('INVALIDCODE');
      expect(coupon, isNull);
    });

    test('calculateDiscount calculates percentage discount', () async {
      final coupon = await couponService.validateCoupon('WELCOME10');
      expect(coupon, isNotNull);

      const cartTotal = 100.0;
      final discount = await couponService.calculateDiscount(
        cartTotal: cartTotal,
        coupon: coupon!,
      );

      expect(discount, 10.0); // 10% of 100
    });

    test('calculateDiscount respects minimum purchase amount', () async {
      final coupon = await couponService.validateCoupon('WELCOME10');
      expect(coupon, isNotNull);

      const cartTotal = 30.0; // Below minimum of 50
      final discount = await couponService.calculateDiscount(
        cartTotal: cartTotal,
        coupon: coupon!,
      );

      expect(discount, 0.0);
    });
  });
}
