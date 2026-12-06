import '../../../core/storage/storage_service.dart';

class AuthRepository {
  final StorageService _storage;
  AuthRepository(this._storage);

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (email.trim().isEmpty || password.trim().length < 4) return false;
    await _storage.setLoggedIn(true, email: email.trim());
    return true;
  }

  Future<void> logout() => _storage.clearAuth();
}
