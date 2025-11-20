// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Order _$OrderFromJson(Map<String, dynamic> json) => Order(
  id: json['id'] as String,
  userId: json['userId'] as String,
  items: (json['items'] as List<dynamic>)
      .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  subtotal: (json['subtotal'] as num).toDouble(),
  shippingCost: (json['shippingCost'] as num).toDouble(),
  discount: (json['discount'] as num).toDouble(),
  totalAmount: (json['totalAmount'] as num).toDouble(),
  status: $enumDecode(_$OrderStatusEnumMap, json['status']),
  couponCode: json['couponCode'] as String?,
  paymentMethod: json['paymentMethod'] as String,
  isPaid: json['isPaid'] as bool? ?? false,
  trackingNumber: json['trackingNumber'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  deliveredAt: json['deliveredAt'] == null
      ? null
      : DateTime.parse(json['deliveredAt'] as String),
);

Map<String, dynamic> _$OrderToJson(Order instance) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'items': instance.items,
  'subtotal': instance.subtotal,
  'shippingCost': instance.shippingCost,
  'discount': instance.discount,
  'totalAmount': instance.totalAmount,
  'status': _$OrderStatusEnumMap[instance.status]!,
  'couponCode': instance.couponCode,
  'paymentMethod': instance.paymentMethod,
  'isPaid': instance.isPaid,
  'trackingNumber': instance.trackingNumber,
  'createdAt': instance.createdAt.toIso8601String(),
  'deliveredAt': instance.deliveredAt?.toIso8601String(),
};

const _$OrderStatusEnumMap = {
  OrderStatus.pending: 'pending',
  OrderStatus.confirmed: 'confirmed',
  OrderStatus.shipped: 'shipped',
  OrderStatus.delivered: 'delivered',
  OrderStatus.cancelled: 'cancelled',
};
