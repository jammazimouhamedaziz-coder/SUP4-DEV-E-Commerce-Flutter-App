# Development Guide

## Getting Started with Development

### Prerequisites
- Flutter SDK 3.0+
- Dart SDK 3.0+
- VS Code or Android Studio
- Git for version control

### Initial Setup

1. **Clone and install dependencies:**
```bash
git clone <repository>
cd SUP4\ DEV\ E-Commerce
flutter pub get
```

2. **Generate code (JSON serialization):**
```bash
flutter pub run build_runner build
```

3. **Run the app:**
```bash
flutter run
```

## Development Workflow

### Code Organization

Follow the Clean Architecture pattern:

```
Feature/Module
├── models/          # Data models for this feature
├── services/        # Business logic interfaces
├── providers/       # Riverpod state management
├── views/           # UI screens
├── widgets/         # Reusable components
└── utils/           # Helper functions
```

### Adding a New Feature

1. **Create the model:**
```dart
// lib/models/feature.dart
class Feature {
  final String id;
  final String name;
  
  Feature({required this.id, required this.name});
}
```

2. **Create the service interface:**
```dart
// lib/services/feature_service.dart
abstract class FeatureService {
  Future<Feature> getFeature(String id);
}
```

3. **Implement mock service:**
```dart
// lib/services/implementations/mock_feature_service.dart
class MockFeatureService implements FeatureService {
  @override
  Future<Feature> getFeature(String id) async {
    // Implementation
  }
}
```

4. **Create providers:**
```dart
// lib/providers/feature_provider.dart
final featureServiceProvider = Provider<FeatureService>((ref) {
  return MockFeatureService();
});

final featureProvider = FutureProvider.family<Feature?, String>((ref, id) async {
  return ref.watch(featureServiceProvider).getFeature(id);
});
```

5. **Build UI:**
```dart
// lib/views/feature_screen.dart
class FeatureScreen extends ConsumerWidget {
  const FeatureScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featureAsync = ref.watch(featureProvider('id'));
    return featureAsync.when(
      loading: () => const LoadingWidget(),
      error: (error, st) => ErrorWidget(message: error.toString()),
      data: (feature) => FeatureView(feature: feature),
    );
  }
}
```

### Styling Guidelines

- Use Material Design 3
- Follow the theme defined in `lib/theme/app_theme.dart`
- Maintain consistent spacing (8px, 16px, 24px)
- Use semantic color names from AppTheme
- Ensure responsive design

### State Management Best Practices

1. **Keep providers simple:**
```dart
// Good
final userProvider = FutureProvider<User>((ref) async {
  return ref.watch(userServiceProvider).getCurrentUser();
});

// Avoid - too much logic in provider
final userProvider = FutureProvider<User>((ref) async {
  final service = ref.watch(userServiceProvider);
  final user = await service.getCurrentUser();
  // Complex logic here
  return user;
});
```

2. **Use StateNotifier for complex state:**
```dart
// For shopping cart with mutations
final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier(ref.watch(cartServiceProvider));
});

// For simple reads
final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.totalPrice);
});
```

3. **Avoid circular dependencies:**
```dart
// Don't do this
final providerA = FutureProvider((ref) {
  return ref.watch(providerB);
});

final providerB = FutureProvider((ref) {
  return ref.watch(providerA);
});
```

### Error Handling

Always provide meaningful error messages:

```dart
productAsync.when(
  loading: () => const LoadingWidget(message: 'Loading products...'),
  error: (error, stackTrace) => ErrorWidget(
    message: 'Failed to load products: $error',
    onRetry: () => ref.refresh(productsProvider),
  ),
  data: (products) => ProductsList(products: products),
);
```

### Testing

#### Unit Tests

Test services independently:

```dart
test('ProductService filters by category', () async {
  final service = MockProductService();
  
  final products = await service.getAllProducts(category: 'Electronics');
  
  expect(products.every((p) => p.category == 'Electronics'), true);
});
```

#### Widget Tests

Test UI components:

```dart
testWidgets('ProductCard displays product info', (WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: ProductCard(
          id: '1',
          name: 'Test Product',
          imageUrl: 'https://example.com/image.jpg',
          price: 99.99,
          rating: 4.5,
          reviewCount: 100,
          isFeatured: false,
          onTap: () {},
        ),
      ),
    ),
  );

  expect(find.text('Test Product'), findsOneWidget);
  expect(find.text('\$99.99'), findsOneWidget);
});
```

Run tests:
```bash
flutter test
flutter test --coverage
```

### Common Issues and Solutions

#### Issue: Providers not updating
**Solution:** Make sure you're watching the provider:
```dart
// Wrong
final value = ref.read(productProvider);

// Correct
final value = ref.watch(productProvider);
```

#### Issue: Infinite rebuilds
**Solution:** Check for circular provider dependencies and avoid mutating state directly:
```dart
// Wrong - mutates state
state.add(newItem);

// Correct - creates new state
state = [...state, newItem];
```

#### Issue: State lost on rebuild
**Solution:** Use StateNotifierProvider for mutable state:
```dart
// Wrong - state lost
final cartProvider = Provider<List<CartItem>>((ref) {
  return [];
});

// Correct - state preserved
final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier(ref.watch(cartServiceProvider));
});
```

### Performance Optimization

1. **Use const constructors:**
```dart
const LoadingWidget(); // Good
LoadingWidget(); // Avoid
```

2. **Memoize expensive computations:**
```dart
final expensiveCalculationProvider = Provider<double>((ref) {
  // This is cached and only recalculated when dependencies change
  return computeExpensiveValue();
});
```

3. **Use list builders for long lists:**
```dart
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemWidget(items[index]),
);
```

4. **Lazy load data:**
```dart
final paginatedProductsProvider = 
    FutureProvider.family<List<Product>, int>((ref, page) async {
  return ref.watch(productServiceProvider)
      .getAllProducts(page: page, pageSize: 20);
});
```

### Debugging

Enable debug logs:
```dart
// In main.dart
if (kDebugMode) {
  debugPrint('Debug mode enabled');
}
```

Use DevTools:
```bash
flutter pub global activate devtools
devtools
```

Check Riverpod state:
```bash
flutter pub add riverpod_generator
```

### Code Quality

1. **Run analyzer:**
```bash
flutter analyze
```

2. **Format code:**
```bash
dart format .
```

3. **Fix issues:**
```bash
dart fix --apply
```

4. **Check coverage:**
```bash
flutter test --coverage
```

### Git Workflow

1. **Create feature branch:**
```bash
git checkout -b feature/add-wishlist
```

2. **Make commits:**
```bash
git commit -m "feat: add wishlist feature"
```

3. **Push and create PR:**
```bash
git push origin feature/add-wishlist
```

### Commit Message Convention

Use conventional commits:

```
feat: add wishlist feature
fix: resolve cart calculation bug
docs: update README
style: format code
refactor: improve cart service
test: add product service tests
chore: update dependencies
```

## Useful Commands

```bash
# Clean build
flutter clean
flutter pub get

# Run with specific target
flutter run -t lib/main.dart

# Build APK
flutter build apk --release

# Build iOS
flutter build ios --release

# Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# Watch for changes
flutter pub run build_runner watch

# Run tests with coverage
flutter test --coverage

# Format code
dart format .

# Analyze code
flutter analyze

# Update dependencies
flutter pub upgrade

# Get specific package version
flutter pub add package_name:version
```

## Useful Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Riverpod Documentation](https://riverpod.dev)
- [GoRouter Documentation](https://pub.dev/packages/go_router)
- [Material Design](https://material.io/design)
- [Dart Documentation](https://dart.dev/guides)

## Contributing Guidelines

1. Follow the code style
2. Write tests for new features
3. Update documentation
4. Create meaningful commit messages
5. Submit PR with clear description
6. Respond to code review feedback

## Release Checklist

- [ ] Update version in pubspec.yaml
- [ ] Update CHANGELOG.md
- [ ] Run `flutter test`
- [ ] Run `flutter analyze`
- [ ] Build APK and iOS
- [ ] Test on real devices
- [ ] Tag release in Git
- [ ] Create GitHub release notes
