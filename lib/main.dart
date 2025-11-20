import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'models/index.dart';
import 'providers/index.dart';
import 'theme/app_theme.dart';
import 'views/admin/admin_home_screen.dart';
import 'views/client/cart_screen.dart';
import 'views/client/checkout_screen.dart';
import 'views/client/client_home_screen.dart';
import 'views/client/login_screen.dart';
import 'views/client/order_history_screen.dart';
import 'views/client/product_details_screen.dart';
import 'views/client/products_screen.dart';
import 'views/client/signup_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    redirect: (context, state) {
      final isLoggedIn = authState != null;
      final isAdmin = authState?.isAdmin ?? false;
      final path = state.uri.path;

      // Redirect unauthenticated users to login
      if (!isLoggedIn && !path.startsWith('/login') && !path.startsWith('/signup')) {
        return '/login';
      }

      // Redirect non-admin users trying to access admin pages
      if (isLoggedIn && !isAdmin && path.startsWith('/admin')) {
        return '/';
      }

      return null;
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      // Client Routes
      GoRoute(
        path: '/',
        builder: (context, state) => const ClientHomeScreen(),
        routes: [
          GoRoute(
            path: 'product/:id',
            builder: (context, state) => ProductDetailsScreen(
              productId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: 'cart',
            builder: (context, state) => const CartScreen(),
          ),
          GoRoute(
            path: 'checkout',
            builder: (context, state) => const CheckoutScreen(),
          ),
          GoRoute(
            path: 'orders',
            builder: (context, state) => const OrderHistoryScreen(),
          ),
        ],
      ),
      // Admin Routes
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminHomeScreen(),
        routes: [
          GoRoute(
            path: 'products',
            builder: (context, state) => const AdminHomeScreen(),
          ),
          GoRoute(
            path: 'orders',
            builder: (context, state) => const AdminHomeScreen(),
          ),
          GoRoute(
            path: 'promotions',
            builder: (context, state) => const AdminHomeScreen(),
          ),
        ],
      ),
    ],
  );
});

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'SUP4 E-Commerce',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerDelegate: router.routerDelegate,
      routeInformationParser: router.routeInformationParser,
      routeInformationProvider: router.routeInformationProvider,
      debugShowCheckedModeBanner: false,
    );
  }
}
