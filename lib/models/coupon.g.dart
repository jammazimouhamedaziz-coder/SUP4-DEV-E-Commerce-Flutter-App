// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Coupon _$CouponFromJson(Map<String, dynamic> json) => Coupon(
  id: json['id'] as String,
  code: json['code'] as String,
  description: json['description'] as String,
  discountAmount: (json['discountAmount'] as num).toDouble(),
  discountPercentage: (json['discountPercentage'] as num?)?.toDouble(),
  minPurchaseAmount: (json['minPurchaseAmount'] as num?)?.toDouble(),
  maxUsageCount: (json['maxUsageCount'] as num?)?.toInt(),
  currentUsageCount: (json['currentUsageCount'] as num?)?.toInt() ?? 0,
  expiryDate: DateTime.parse(json['expiryDate'] as String),
  isActive: json['isActive'] as bool? ?? true,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$CouponToJson(Coupon instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'description': instance.description,
  'discountAmount': instance.discountAmount,
  'discountPercentage': instance.discountPercentage,
  'minPurchaseAmount': instance.minPurchaseAmount,
  'maxUsageCount': instance.maxUsageCount,
  'currentUsageCount': instance.currentUsageCount,
  'expiryDate': instance.expiryDate.toIso8601String(),
  'isActive': instance.isActive,
  'createdAt': instance.createdAt.toIso8601String(),
};
