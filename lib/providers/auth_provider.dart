import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/index.dart';
import '../services/implementations/mock_auth_service.dart';
import '../services/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return MockAuthService();
});

final authStateProvider = StateNotifierProvider<AuthNotifier, User?>((ref) {
  return AuthNotifier(ref.watch(authServiceProvider));
});

class AuthNotifier extends StateNotifier<User?> {
  final AuthService _authService;

  AuthNotifier(this._authService) : super(null);

  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      await _authService.signUp(
        email: email,
        password: password,
        fullName: fullName,
      );

      final userId = _authService.getCurrentUserId()!;
      state = User(
        id: userId,
        email: email,
        fullName: fullName,
        role: UserRole.client,
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await _authService.signIn(
        email: email,
        password: password,
      );

      final userId = _authService.getCurrentUserId()!;
      // In a real app, you'd fetch user data from backend
      final isAdmin = email.contains('admin');
      state = User(
        id: userId,
        email: email,
        fullName: email.split('@')[0],
        role: isAdmin ? UserRole.admin : UserRole.client,
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> signOut() async {
    try {
      await _authService.signOut();
      state = null;
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> resetPassword(String email) async {
    try {
      return await _authService.resetPassword(email);
    } catch (e) {
      return false;
    }
  }
}

final isLoggedInProvider = FutureProvider<bool>((ref) async {
  return await ref.watch(authServiceProvider).isLoggedIn();
});

final currentUserIdProvider = Provider<String?>((ref) {
  return ref.watch(authServiceProvider).getCurrentUserId();
});

final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authStateProvider);
});

final isAdminProvider = Provider<bool>((ref) {
  final user = ref.watch(authStateProvider);
  return user?.isAdmin ?? false;
});
