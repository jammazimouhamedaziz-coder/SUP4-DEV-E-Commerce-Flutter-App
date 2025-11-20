import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/index.dart';
import '../../providers/index.dart';
import '../../widgets/index.dart';
import 'cart_screen.dart';
import 'order_history_screen.dart';
import 'products_screen.dart';

class ClientHomeScreen extends ConsumerStatefulWidget {
  const ClientHomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ClientHomeScreen> createState() => _ClientHomeScreenState();
}

class _ClientHomeScreenState extends ConsumerState<ClientHomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    ProductsScreen(),
    CartScreen(),
    OrderHistoryScreen(),
  ];

  List<PopupMenuEntry<String>> _buildMenuItems(BuildContext context, User? user) {
    if (user != null) {
      return [
        PopupMenuItem(
          child: const Text('Profile'),
          onTap: () {
            // TODO: Navigate to profile screen
          },
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          child: const Text('Logout'),
          onTap: () {
            ref.read(authStateProvider.notifier).signOut();
            Navigator.of(context).pushReplacementNamed('/login');
          },
        ),
      ];
    } else {
      return [
        PopupMenuItem(
          child: const Text('Login'),
          onTap: () {
            Navigator.of(context).pushNamed('/login');
          },
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final cartItemCount = ref.watch(cartItemCountProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SUP4 E-Commerce'),
        elevation: 0,
        actions: [
          if (user != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Text(
                  'Hi, ${user.fullName.split(' ').first}',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ),
          PopupMenuButton<String>(
            itemBuilder: (context) => _buildMenuItems(context, user),
          ),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text(cartItemCount.toString()),
              isLabelVisible: cartItemCount > 0,
              child: const Icon(Icons.shopping_cart),
            ),
            label: 'Cart',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Orders',
          ),
        ],
      ),
    );
  }
}
