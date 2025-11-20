import '../models/index.dart';

abstract class UserService {
  Future<User?> getUserById(String userId);

  Future<User> updateUser(User user);

  Future<User> updateUserProfile({
    required String userId,
    String? fullName,
    String? phoneNumber,
    String? address,
    String? city,
    String? postalCode,
    String? country,
  });

  Future<bool> deleteUser(String userId);

  Future<List<User>> getAllUsers();

  Future<List<User>> getUsersByRole(UserRole role);
}
