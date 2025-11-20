import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/index.dart';
import '../services/implementations/mock_user_service.dart';
import '../services/user_service.dart';

final userServiceProvider = Provider<UserService>((ref) {
  return MockUserService();
});

final userProvider = FutureProvider.family<User?, String>((ref, userId) async {
  return ref.watch(userServiceProvider).getUserById(userId);
});

final allUsersProvider = FutureProvider<List<User>>((ref) async {
  return ref.watch(userServiceProvider).getAllUsers();
});

final clientsProvider = FutureProvider<List<User>>((ref) async {
  return ref.watch(userServiceProvider).getUsersByRole(UserRole.client);
});

final adminsProvider = FutureProvider<List<User>>((ref) async {
  return ref.watch(userServiceProvider).getUsersByRole(UserRole.admin);
});

final userProfileProvider =
    StateNotifierProvider<UserProfileNotifier, User?>((ref) {
  return UserProfileNotifier(ref.watch(userServiceProvider));
});

class UserProfileNotifier extends StateNotifier<User?> {
  final UserService _userService;

  UserProfileNotifier(this._userService) : super(null);

  Future<void> loadUser(String userId) async {
    state = await _userService.getUserById(userId);
  }

  Future<void> updateProfile({
    required String userId,
    String? fullName,
    String? phoneNumber,
    String? address,
    String? city,
    String? postalCode,
    String? country,
  }) async {
    await _userService.updateUserProfile(
      userId: userId,
      fullName: fullName,
      phoneNumber: phoneNumber,
      address: address,
      city: city,
      postalCode: postalCode,
      country: country,
    );
    state = await _userService.getUserById(userId);
  }
}
