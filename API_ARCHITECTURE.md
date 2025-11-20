# API Architecture Documentation

## Overview

The app uses a Service-based architecture with Riverpod for state management. All API communication is abstracted through service interfaces.

## Architecture Layers

```
Presentation Layer (Screens)
         ↓
State Management Layer (Riverpod Providers)
         ↓
Service Layer (Business Logic)
         ↓
Data Layer (Mock/Firebase)
```

## Service Interfaces

### 1. AuthService
Handles user authentication and authorization.

**Methods:**
- `signUp()` - Register new user
- `signIn()` - Login user
- `signOut()` - Logout user
- `resetPassword()` - Password reset
- `isLoggedIn()` - Check authentication status
- `getCurrentUserId()` - Get current user ID
- `getCurrentUserEmail()` - Get current user email

**Example Usage:**
```dart
final authService = ref.watch(authServiceProvider);
await authService.signIn(email: 'user@example.com', password: 'password');
```

### 2. ProductService
Manages product data and operations.

**Methods:**
- `getAllProducts()` - Fetch all products with optional filters
- `getProductById()` - Get single product
- `createProduct()` - Add new product (admin)
- `updateProduct()` - Update product (admin)
- `deleteProduct()` - Remove product (admin)
- `getProductsByIds()` - Batch fetch products
- `updateStock()` - Update product stock
- `getFeaturedProducts()` - Get featured items

**Filters:**
```dart
getAllProducts(
  category: 'Electronics',
  searchQuery: 'iPhone',
  onlyFeatured: true,
)
```

### 3. CartService
Manages shopping cart operations.

**Methods:**
- `getCart()` - Retrieve cart items
- `addToCart()` - Add item to cart
- `removeFromCart()` - Remove item
- `updateQuantity()` - Change item quantity
- `clearCart()` - Empty cart
- `getCartTotal()` - Calculate total
- `saveCart()` - Persist cart

### 4. OrderService
Handles order operations.

**Methods:**
- `createOrder()` - Create new order
- `getOrderById()` - Fetch order details
- `getUserOrders()` - Get user's orders
- `getAllOrders()` - Get all orders (admin)
- `updateOrderStatus()` - Update status
- `cancelOrder()` - Cancel order
- `updateTrackingNumber()` - Add tracking info

**Order Status Flow:**
```
pending → confirmed → shipped → delivered
   ↓
cancelled (any state)
```

### 5. CouponService
Manages discount coupons.

**Methods:**
- `validateCoupon()` - Check coupon validity
- `getAllCoupons()` - Fetch all coupons
- `createCoupon()` - Create new coupon (admin)
- `updateCoupon()` - Update coupon (admin)
- `deleteCoupon()` - Remove coupon (admin)
- `calculateDiscount()` - Compute discount amount

### 6. PaymentService
Handles payment processing.

**Methods:**
- `processPayment()` - Process payment
- `validatePaymentDetails()` - Validate card info
- `getPaymentStatus()` - Check payment status
- `refundPayment()` - Issue refund

### 7. PromotionService
Manages promotional campaigns.

**Methods:**
- `getAllPromotions()` - Fetch all promotions
- `getPromotionById()` - Get single promotion
- `createPromotion()` - Create promotion (admin)
- `updatePromotion()` - Update promotion (admin)
- `deletePromotion()` - Remove promotion (admin)
- `getValidPromotions()` - Get active promotions
- `getPromotionsForProduct()` - Get promotions for item

### 8. UserService
Manages user profiles.

**Methods:**
- `getUserById()` - Fetch user details
- `updateUser()` - Update user
- `updateUserProfile()` - Update profile info
- `deleteUser()` - Remove user (admin)
- `getAllUsers()` - Fetch all users (admin)
- `getUsersByRole()` - Filter users by role

## State Management with Riverpod

### Provider Types

**Simple Providers:**
```dart
final productsProvider = FutureProvider<List<Product>>((ref) async {
  return ref.watch(productServiceProvider).getAllProducts();
});
```

**State Notifier Providers:**
```dart
final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier(ref.watch(cartServiceProvider));
});
```

**Family Providers (with parameters):**
```dart
final productProvider = FutureProvider.family<Product?, String>((ref, id) async {
  return ref.watch(productServiceProvider).getProductById(id);
});
```

### Usage Examples

**Reading State:**
```dart
final products = ref.watch(productsProvider);

products.when(
  loading: () => LoadingWidget(),
  error: (error, st) => ErrorWidget(message: error.toString()),
  data: (products) => ProductsList(products: products),
);
```

**Updating State:**
```dart
// Add to cart
ref.read(cartProvider.notifier).addToCart(product, quantity);

// Update order status
ref.read(ordersProvider.notifier).updateOrderStatus(orderId, status);
```

**Combining Providers:**
```dart
final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.totalPrice);
});
```

## Error Handling

All services should handle errors gracefully:

```dart
try {
  final product = await productService.getProductById(id);
  return product;
} catch (e) {
  print('Error fetching product: $e');
  return null;
}
```

## Data Models

### Product
```dart
class Product {
  final String id;
  final String name;
  final double price;
  final double? discountPrice;
  final String category;
  final int stock;
  final double rating;
  final bool isFeatured;
}
```

### Order
```dart
class Order {
  final String id;
  final String userId;
  final List<CartItem> items;
  final double totalAmount;
  final OrderStatus status;
  final DateTime createdAt;
}
```

### Coupon
```dart
class Coupon {
  final String code;
  final double discountAmount;
  final double? discountPercentage;
  final DateTime expiryDate;
  final bool isValid;
}
```

## Migration Guide

### From Mock Services to Firebase

1. Create Firebase service implementations
2. Update providers to use Firebase services
3. Implement proper error handling
4. Add data validation
5. Set up Firestore security rules
6. Test with Firebase Emulator

Example:
```dart
// Before (Mock)
final productServiceProvider = Provider<ProductService>((ref) {
  return MockProductService();
});

// After (Firebase)
final productServiceProvider = Provider<ProductService>((ref) {
  return FirebaseProductService();
});
```

## Performance Considerations

1. **Pagination**: Implement for large datasets
2. **Caching**: Use Riverpod's caching capabilities
3. **Lazy Loading**: Load data on demand
4. **Indexes**: Create Firestore indexes for common queries
5. **Batch Operations**: Group operations to reduce calls

## Best Practices

1. Always handle loading and error states
2. Use family providers for parameterized queries
3. Keep services thin and focused
4. Validate input data
5. Implement proper error messages
6. Use transactions for critical operations
7. Test services independently
8. Document service contracts

## Extending the Architecture

To add a new service:

1. Create service interface in `services/`
2. Create implementation in `services/implementations/`
3. Create provider in `providers/`
4. Implement UI screens using the provider

Example:
```dart
// 1. Service interface
abstract class NotificationService {
  Future<void> sendNotification(String message);
}

// 2. Implementation
class FirebaseNotificationService implements NotificationService {
  // Implementation
}

// 3. Provider
final notificationServiceProvider = Provider<NotificationService>((ref) {
  return FirebaseNotificationService();
});

// 4. Use in UI
ref.read(notificationServiceProvider).sendNotification('Order confirmed!');
```
