import 'package:uuid/uuid.dart';
import '../auth_service.dart';

class MockAuthService implements AuthService {
  String? _currentUserId;
  String? _currentUserEmail;

  @override
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUserId = const Uuid().v4();
    _currentUserEmail = email;
    return true;
  }

  @override
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (email.contains('admin')) {
      _currentUserId = 'admin_123';
    } else {
      _currentUserId = 'user_123';
    }
    _currentUserEmail = email;
    return true;
  }

  @override
  Future<bool> signOut() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _currentUserId = null;
    _currentUserEmail = null;
    return true;
  }

  @override
  Future<bool> resetPassword(String email) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }

  @override
  Future<bool> isLoggedIn() async {
    return _currentUserId != null;
  }

  @override
  String? getCurrentUserId() => _currentUserId;

  @override
  String? getCurrentUserEmail() => _currentUserEmail;
}
