abstract interface class IAuthRepository {
  Future<bool> restoreSession();
  Future<void> login({required String email, required String password});
  Future<void> createAccount({
    required String name,
    required String email,
    required String password,
    required DateTime birthDate,
    required String gender,
  });
  Future<void> resetPassword(String email);
}
