import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/index.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allOrdersAsync = ref.watch(allOrdersProvider);
    final productsAsync = ref.watch(productsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats Cards
            allOrdersAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (error, stackTrace) => const SizedBox.shrink(),
              data: (orders) {
                final totalRevenue =
                    orders.fold<double>(0, (sum, order) => sum + order.totalAmount);
                final totalOrders = orders.length;
                final deliveredOrders = orders
                    .where((o) => o.status.toString().contains('delivered'))
                    .length;

                return Column(
                  children: [
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      children: [
                        _StatCard(
                          label: 'Total Orders',
                          value: totalOrders.toString(),
                          icon: Icons.shopping_cart,
                          theme: theme,
                        ),
                        _StatCard(
                          label: 'Revenue',
                          value:
                              '\$${totalRevenue.toStringAsFixed(2)}',
                          icon: Icons.attach_money,
                          theme: theme,
                        ),
                        _StatCard(
                          label: 'Delivered',
                          value: deliveredOrders.toString(),
                          icon: Icons.check_circle,
                          theme: theme,
                        ),
                        productsAsync.when(
                          loading: () => _StatCard(
                            label: 'Products',
                            value: '...',
                            icon: Icons.inventory,
                            theme: theme,
                          ),
                          error: (e, st) => _StatCard(
                            label: 'Products',
                            value: '0',
                            icon: Icons.inventory,
                            theme: theme,
                          ),
                          data: (products) => _StatCard(
                            label: 'Products',
                            value: products.length.toString(),
                            icon: Icons.inventory,
                            theme: theme,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],
                );
              },
            ),
            // Quick Actions
            Text(
              'Quick Actions',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                _ActionCard(
                  label: 'Manage Products',
                  icon: Icons.inventory,
                  onTap: () {
                    Navigator.of(context)
                        .pushNamed('/admin/products');
                  },
                  theme: theme,
                ),
                _ActionCard(
                  label: 'Manage Orders',
                  icon: Icons.shopping_cart,
                  onTap: () {
                    Navigator.of(context).pushNamed('/admin/orders');
                  },
                  theme: theme,
                ),
                _ActionCard(
                  label: 'Manage Promotions',
                  icon: Icons.local_offer,
                  onTap: () {
                    Navigator.of(context)
                        .pushNamed('/admin/promotions');
                  },
                  theme: theme,
                ),
                _ActionCard(
                  label: 'View Reports',
                  icon: Icons.bar_chart,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Reports coming soon'),
                      ),
                    );
                  },
                  theme: theme,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final ThemeData theme;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              icon,
              color: theme.colorScheme.primary,
              size: 32,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: theme.textTheme.headlineSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final ThemeData theme;

  const _ActionCard({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
