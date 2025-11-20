// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promotion.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Promotion _$PromotionFromJson(Map<String, dynamic> json) => Promotion(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  type: $enumDecode(_$PromotionTypeEnumMap, json['type']),
  value: (json['value'] as num).toDouble(),
  applicableProductIds: (json['applicableProductIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  startDate: DateTime.parse(json['startDate'] as String),
  endDate: DateTime.parse(json['endDate'] as String),
  isActive: json['isActive'] as bool? ?? true,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$PromotionToJson(Promotion instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'type': _$PromotionTypeEnumMap[instance.type]!,
  'value': instance.value,
  'applicableProductIds': instance.applicableProductIds,
  'startDate': instance.startDate.toIso8601String(),
  'endDate': instance.endDate.toIso8601String(),
  'isActive': instance.isActive,
  'createdAt': instance.createdAt.toIso8601String(),
};

const _$PromotionTypeEnumMap = {
  PromotionType.percentageDiscount: 'percentageDiscount',
  PromotionType.fixedDiscount: 'fixedDiscount',
  PromotionType.freeShipping: 'freeShipping',
};
