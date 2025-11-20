import 'package:json_annotation/json_annotation.dart';

part 'coupon.g.dart';

@JsonSerializable()
class Coupon {
  final String id;
  final String code;
  final String description;
  final double discountAmount;
  final double? discountPercentage;
  final double? minPurchaseAmount;
  final int? maxUsageCount;
  final int currentUsageCount;
  final DateTime expiryDate;
  final bool isActive;
  final DateTime createdAt;

  Coupon({
    required this.id,
    required this.code,
    required this.description,
    required this.discountAmount,
    this.discountPercentage,
    this.minPurchaseAmount,
    this.maxUsageCount,
    this.currentUsageCount = 0,
    required this.expiryDate,
    this.isActive = true,
    required this.createdAt,
  });

  bool get isExpired => expiryDate.isBefore(DateTime.now());

  bool get isMaxUsageReached =>
      maxUsageCount != null && currentUsageCount >= maxUsageCount!;

  bool get isValid => isActive && !isExpired && !isMaxUsageReached;

  factory Coupon.fromJson(Map<String, dynamic> json) =>
      _$CouponFromJson(json);

  Map<String, dynamic> toJson() => _$CouponToJson(this);

  Coupon copyWith({
    String? id,
    String? code,
    String? description,
    double? discountAmount,
    double? discountPercentage,
    double? minPurchaseAmount,
    int? maxUsageCount,
    int? currentUsageCount,
    DateTime? expiryDate,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return Coupon(
      id: id ?? this.id,
      code: code ?? this.code,
      description: description ?? this.description,
      discountAmount: discountAmount ?? this.discountAmount,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      minPurchaseAmount: minPurchaseAmount ?? this.minPurchaseAmount,
      maxUsageCount: maxUsageCount ?? this.maxUsageCount,
      currentUsageCount: currentUsageCount ?? this.currentUsageCount,
      expiryDate: expiryDate ?? this.expiryDate,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
