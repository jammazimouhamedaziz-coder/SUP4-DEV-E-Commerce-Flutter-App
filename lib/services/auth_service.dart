abstract class AuthService {
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
  });

  Future<bool> signIn({
    required String email,
    required String password,
  });

  Future<bool> signOut();

  Future<bool> resetPassword(String email);

  Future<bool> isLoggedIn();

  String? getCurrentUserId();

  String? getCurrentUserEmail();
}
