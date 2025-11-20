import 'package:json_annotation/json_annotation.dart';
import 'cart_item.dart';

part 'order.g.dart';

enum OrderStatus { pending, confirmed, shipped, delivered, cancelled }

@JsonSerializable()
class Order {
  final String id;
  final String userId;
  final List<CartItem> items;
  final double subtotal;
  final double shippingCost;
  final double discount;
  final double totalAmount;
  final OrderStatus status;
  final String? couponCode;
  final String paymentMethod;
  final bool isPaid;
  final String? trackingNumber;
  final DateTime createdAt;
  final DateTime? deliveredAt;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.shippingCost,
    required this.discount,
    required this.totalAmount,
    required this.status,
    this.couponCode,
    required this.paymentMethod,
    this.isPaid = false,
    this.trackingNumber,
    required this.createdAt,
    this.deliveredAt,
  });

  bool get canBeCancelled => 
      status == OrderStatus.pending || status == OrderStatus.confirmed;

  factory Order.fromJson(Map<String, dynamic> json) =>
      _$OrderFromJson(json);

  Map<String, dynamic> toJson() => _$OrderToJson(this);

  Order copyWith({
    String? id,
    String? userId,
    List<CartItem>? items,
    double? subtotal,
    double? shippingCost,
    double? discount,
    double? totalAmount,
    OrderStatus? status,
    String? couponCode,
    String? paymentMethod,
    bool? isPaid,
    String? trackingNumber,
    DateTime? createdAt,
    DateTime? deliveredAt,
  }) {
    return Order(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      shippingCost: shippingCost ?? this.shippingCost,
      discount: discount ?? this.discount,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      couponCode: couponCode ?? this.couponCode,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      isPaid: isPaid ?? this.isPaid,
      trackingNumber: trackingNumber ?? this.trackingNumber,
      createdAt: createdAt ?? this.createdAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
    );
  }
}
