import 'package:json_annotation/json_annotation.dart';

part 'promotion.g.dart';

enum PromotionType { percentageDiscount, fixedDiscount, freeShipping }

@JsonSerializable()
class Promotion {
  final String id;
  final String title;
  final String description;
  final PromotionType type;
  final double value;
  final List<String> applicableProductIds;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;
  final DateTime createdAt;

  Promotion({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.value,
    required this.applicableProductIds,
    required this.startDate,
    required this.endDate,
    this.isActive = true,
    required this.createdAt,
  });

  bool get isValid {
    final now = DateTime.now();
    return isActive && now.isAfter(startDate) && now.isBefore(endDate);
  }

  Promotion copyWith({
    String? id,
    String? title,
    String? description,
    PromotionType? type,
    double? value,
    List<String>? applicableProductIds,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return Promotion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      value: value ?? this.value,
      applicableProductIds: applicableProductIds ?? this.applicableProductIds,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory Promotion.fromJson(Map<String, dynamic> json) =>
      _$PromotionFromJson(json);

  Map<String, dynamic> toJson() => _$PromotionToJson(this);
}
