import 'package:flutter_test/flutter_test.dart';
import 'package:sup4_dev_ecommerce/models/index.dart';
import 'package:sup4_dev_ecommerce/services/implementations/mock_auth_service.dart';

void main() {
  group('AuthService Tests', () {
    late MockAuthService authService;

    setUp(() {
      authService = MockAuthService();
    });

    test('Sign up creates new user', () async {
      final result = await authService.signUp(
        email: 'test@example.com',
        password: 'password123',
        fullName: 'Test User',
      );

      expect(result, true);
      expect(authService.getCurrentUserEmail(), 'test@example.com');
    });

    test('Sign in sets current user', () async {
      final result = await authService.signIn(
        email: 'user@example.com',
        password: 'password123',
      );

      expect(result, true);
      expect(authService.getCurrentUserId(), isNotNull);
    });

    test('Sign out clears current user', () async {
      await authService.signIn(
        email: 'user@example.com',
        password: 'password123',
      );

      final result = await authService.signOut();
      expect(result, true);
      expect(authService.getCurrentUserId(), isNull);
    });

    test('isLoggedIn returns correct status', () async {
      expect(await authService.isLoggedIn(), false);

      await authService.signIn(
        email: 'user@example.com',
        password: 'password123',
      );

      expect(await authService.isLoggedIn(), true);
    });
  });
}
