import '../../domain/repositories/i_auth_repository.dart';
import '../services/firebase_auth_service.dart';

class AuthRepository implements IAuthRepository {
  AuthRepository({FirebaseAuthService? service}) : _service = service ?? FirebaseAuthService();
  final FirebaseAuthService _service;
  @override
  Future<bool> restoreSession() => _service.restoreSession();
  @override
  Future<void> login({required String email, required String password}) =>
      _service.login(email: email.trim(), password: password);
  @override
  Future<void> createAccount({
    required String name,
    required String email,
    required String password,
    required DateTime birthDate,
    required String gender,
  }) => _service.createAccount(
    name: name.trim(),
    email: email.trim(),
    password: password,
    birthDate: birthDate,
    gender: gender,
  );
  @override
  Future<void> resetPassword(String email) => _service.resetPassword(email.trim());
}
