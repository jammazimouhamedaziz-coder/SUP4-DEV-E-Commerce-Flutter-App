import 'package:uuid/uuid.dart';
import '../../models/index.dart';
import '../user_service.dart';

class MockUserService implements UserService {
  final List<User> _users = [
    User(
      id: 'user_123',
      email: 'john@example.com',
      fullName: 'John Doe',
      phoneNumber: '+1 234 567 8900',
      profileImageUrl: null,
      role: UserRole.client,
      address: '123 Main Street',
      city: 'New York',
      postalCode: '10001',
      country: 'USA',
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 60)),
      updatedAt: DateTime.now(),
    ),
    User(
      id: 'admin_123',
      email: 'admin@example.com',
      fullName: 'Admin User',
      phoneNumber: '+1 987 654 3210',
      profileImageUrl: null,
      role: UserRole.admin,
      address: 'Admin Office',
      city: 'New York',
      postalCode: '10001',
      country: 'USA',
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 90)),
      updatedAt: DateTime.now(),
    ),
  ];

  @override
  Future<User?> getUserById(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _users.firstWhere((u) => u.id == userId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<User> updateUser(User user) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _users.indexWhere((u) => u.id == user.id);
    if (index != -1) {
      final updated = user.copyWith(updatedAt: DateTime.now());
      _users[index] = updated;
      return updated;
    }
    throw Exception('User not found');
  }

  @override
  Future<User> updateUserProfile({
    required String userId,
    String? fullName,
    String? phoneNumber,
    String? address,
    String? city,
    String? postalCode,
    String? country,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final user = await getUserById(userId);
    if (user != null) {
      final updated = user.copyWith(
        fullName: fullName,
        phoneNumber: phoneNumber,
        address: address,
        city: city,
        postalCode: postalCode,
        country: country,
        updatedAt: DateTime.now(),
      );
      return updateUser(updated);
    }
    throw Exception('User not found');
  }

  @override
  Future<bool> deleteUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _users.removeWhere((u) => u.id == userId);
    return true;
  }

  @override
  Future<List<User>> getAllUsers() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_users);
  }

  @override
  Future<List<User>> getUsersByRole(UserRole role) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _users.where((u) => u.role == role).toList();
  }
}
