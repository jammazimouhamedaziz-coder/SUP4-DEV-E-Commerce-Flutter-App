# Quick Start Guide

## 5-Minute Setup

### 1. Clone and Install
```bash
cd "SUP4 DEV E-Commerce"
flutter pub get
```

### 2. Run the App
```bash
flutter run
```

### 3. Test Credentials
- **Client**: user@example.com / password123
- **Admin**: admin@example.com / password123

## App Navigation

### Client Flow
```
Login → Home (Products) → Product Details → Cart → Checkout → Order History
```

### Admin Flow
```
Login → Dashboard → Products | Orders | Promotions
```

## Quick Feature Tour

### For Users
1. **Browse Products**
   - View product catalog
   - Search and filter
   - Check ratings and prices

2. **Shop**
   - Click "Add to Cart"
   - View cart summary
   - Apply coupon codes (e.g., "WELCOME10")
   - Proceed to checkout

3. **Checkout**
   - Select payment method
   - Review order summary
   - Place order

4. **Track Orders**
   - View order history
   - Check order status
   - View tracking information

### For Admins
1. **Dashboard**
   - View total orders and revenue
   - Quick navigation to management screens

2. **Manage Products**
   - View all products
   - Edit product details
   - Manage stock levels

3. **Manage Orders**
   - View all orders
   - Update order status
   - View order details

4. **Manage Promotions**
   - Create promotional campaigns
   - Set discount percentages
   - Manage promotion validity

## Available Coupons (Demo)

- **WELCOME10** - 10% off (min. $50)
- **SAVE20** - $20 off (min. $100)
- **SUMMER25** - 25% off summer collection

## Demo Products

1. iPhone 15 Pro - $899.99 (on sale from $999.99)
2. Samsung Galaxy S24 - $899.99
3. Sony WH-1000XM5 Headphones - $349.99 (on sale)
4. iPad Air 2024 - $549.99 (on sale)
5. MacBook Pro 16" - $2,499.99
6. Samsung Smart TV 55" - $699.99 (on sale)

## File Structure Quick Reference

```
lib/
├── main.dart              # Start here - app entry point
├── models/                # Data structures
├── services/              # Business logic
├── providers/             # State management
├── views/
│   ├── client/           # User screens
│   └── admin/            # Admin screens
├── widgets/              # UI components
└── theme/                # App styling
```

## Common Tasks

### Add to Cart
```
Products Screen → Click Product Card → Add to Cart button
```

### Apply Coupon
```
Cart Screen → "Have a coupon code?" → Enter code
```

### Change Order Status (Admin)
```
Orders Management → Select Order → Update Status
```

### Create Promotion (Admin)
```
Promotions → Add button → Fill in details
```

## Testing

Run tests:
```bash
flutter test
```

Individual test files:
```bash
flutter test test/auth_service_test.dart
flutter test test/product_service_test.dart
flutter test test/cart_service_test.dart
flutter test test/coupon_service_test.dart
```

## Troubleshooting

**App won't start?**
```bash
flutter clean
flutter pub get
flutter run
```

**Build issues?**
```bash
flutter pub upgrade
flutter run -v  # Verbose output
```

**Need to check state?**
Look in `lib/providers/` for how data is managed.

## Next Steps

1. **Review the code** in `lib/` directory
2. **Read IMPLEMENTATION_SUMMARY.md** for overview
3. **Check DEVELOPMENT.md** for coding guidelines
4. **Review API_ARCHITECTURE.md** for service patterns
5. **Follow FIREBASE_SETUP.md** to integrate Firebase

## Documentation

- 📖 **README.md** - Full documentation
- 🏗️ **API_ARCHITECTURE.md** - Service and state management guide
- 🔥 **FIREBASE_SETUP.md** - Firebase integration steps
- 💻 **DEVELOPMENT.md** - Development workflow
- 📋 **IMPLEMENTATION_SUMMARY.md** - What's been built
- ⚡ **This file** - Quick reference

## Key Files to Study

### If you want to understand:

**State Management:**
- `lib/providers/auth_provider.dart`
- `lib/providers/cart_provider.dart`

**Service Layer:**
- `lib/services/product_service.dart`
- `lib/services/implementations/mock_product_service.dart`

**UI Screens:**
- `lib/views/client/client_home_screen.dart`
- `lib/views/admin/admin_home_screen.dart`

**Routing:**
- `lib/main.dart` (routerProvider)

**Theming:**
- `lib/theme/app_theme.dart`

## IDE Setup

### VS Code Extensions
```
Recommended:
- Flutter
- Dart
- Pubspec Assist
- Better Comments
- Error Lens
```

### Android Studio
- Built-in Flutter and Dart plugins
- Enhanced IDE support
- Better debugging

## Performance

The app uses:
- ✅ Efficient state management with Riverpod
- ✅ Lazy loading for products
- ✅ List builders for long lists
- ✅ Image caching ready
- ✅ Mock data (no network delays)

## Code Organization

**Follow this pattern for new features:**

```
MyFeature/
├── my_feature_model.dart
├── my_feature_service.dart (interface)
├── my_feature_service_impl.dart (mock)
├── my_feature_provider.dart
└── my_feature_screen.dart
```

## Database (When Ready)

Currently using mock data. To switch to Firebase:

1. Follow `FIREBASE_SETUP.md`
2. Create Firebase service implementations
3. Update providers to use Firebase
4. Update Firestore rules

## Deployment Checklist

Before deploying:
- [ ] Run `flutter test`
- [ ] Run `flutter analyze`
- [ ] Update version in pubspec.yaml
- [ ] Test on physical device
- [ ] Build APK/iOS release
- [ ] Test release build

## Support

For questions about:
- **Architecture**: See `API_ARCHITECTURE.md`
- **Development**: See `DEVELOPMENT.md`
- **Setup**: See `FIREBASE_SETUP.md`
- **Implementation**: See `IMPLEMENTATION_SUMMARY.md`

## Tips & Tricks

1. **Use hot reload** during development
2. **Check Riverpod state** in providers
3. **Mock services** make testing easy
4. **Follow Material Design** for consistency
5. **Keep screens simple** - move logic to providers

---

**Ready to build?** Start by running `flutter run` and exploring the app!
