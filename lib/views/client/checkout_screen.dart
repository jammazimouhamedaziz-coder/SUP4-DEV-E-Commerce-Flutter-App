import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/index.dart';
import '../../providers/index.dart';
import '../../widgets/index.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  String? selectedPaymentMethod;
  late PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final userId = ref.watch(currentUserIdProvider);
    final appliedCoupon = ref.watch(appliedCouponProvider);
    final theme = Theme.of(context);

    if (userId == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Checkout')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Please log in to proceed'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pushNamed('/login'),
                child: const Text('Go to Login'),
              ),
            ],
          ),
        ),
      );
    }

    if (cart.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Checkout')),
        body: const EmptyStateWidget(
          title: 'Cart is empty',
          description: 'Add some items before checking out',
        ),
      );
    }

    final subtotal = cart.fold<double>(
      0,
      (sum, item) => sum + item.totalPrice,
    );
    const shippingCost = 10.0;
    double discount = 0;
    if (appliedCoupon != null) {
      if (appliedCoupon.discountPercentage != null) {
        discount = (subtotal * appliedCoupon.discountPercentage!) / 100;
      } else {
        discount = appliedCoupon.discountAmount;
      }
    }
    final total = subtotal + shippingCost - discount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order Summary
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Order Summary',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Subtotal:', style: theme.textTheme.bodySmall),
                          Text(
                            '\$${subtotal.toStringAsFixed(2)}',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Shipping:', style: theme.textTheme.bodySmall),
                          Text(
                            '\$${shippingCost.toStringAsFixed(2)}',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                      if (discount > 0) ...[
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Discount:',
                                style: theme.textTheme.bodySmall),
                            Text(
                              '-\$${discount.toStringAsFixed(2)}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ],
                      const Divider(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total:',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              )),
                          Text(
                            '\$${total.toStringAsFixed(2)}',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Payment Method Selection
              Text(
                'Payment Method',
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    RadioListTile<String>(
                      title: const Text('Credit/Debit Card'),
                      value: 'card',
                      groupValue: selectedPaymentMethod,
                      onChanged: (value) {
                        setState(() => selectedPaymentMethod = value);
                      },
                    ),
                    RadioListTile<String>(
                      title: const Text('PayPal'),
                      value: 'paypal',
                      groupValue: selectedPaymentMethod,
                      onChanged: (value) {
                        setState(() => selectedPaymentMethod = value);
                      },
                    ),
                    RadioListTile<String>(
                      title: const Text('Bank Transfer'),
                      value: 'bank',
                      groupValue: selectedPaymentMethod,
                      onChanged: (value) {
                        setState(() => selectedPaymentMethod = value);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Place Order Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: selectedPaymentMethod != null
                      ? () async {
                          final order = await ref
                              .read(ordersProvider.notifier)
                              .createOrder(
                                userId: userId,
                                items: cart,
                                subtotal: subtotal,
                                shippingCost: shippingCost,
                                discount: discount,
                                couponCode: appliedCoupon?.code,
                                paymentMethod: selectedPaymentMethod!,
                              );

                          // Clear cart
                          await ref.read(cartProvider.notifier).clearCart();

                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    'Order placed successfully! Order ID: ${order.id.substring(0, 8)}'),
                                duration: const Duration(seconds: 3),
                              ),
                            );
                            Navigator.of(context)
                                .popUntil(
                                  (route) => route.isFirst,
                                );
                          }
                        }
                      : null,
                  child: const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text('Place Order'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
