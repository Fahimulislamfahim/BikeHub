import '../entities/user.dart';
import '../../data/repositories/user_repository.dart';
import '../../core/utils/crypto_utils.dart';

class AuthUseCase {
  final UserRepository repository;

  AuthUseCase(this.repository);

  Future<User?> login(String email, String password) async {
    final user = await repository.getUserByEmail(email);
    if (user != null) {
      final inputHash = CryptoUtils.hashPassword(password);
      if (user.passwordHash == inputHash) {
        return user;
      }
    }
    return null;
  }

  Future<User> registerUser({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    final hash = CryptoUtils.hashPassword(password);
    final user = User(
      name: name,
      email: email,
      passwordHash: hash,
      role: role,
      createdAt: DateTime.now(),
    );
    await repository.insertUser(user);
    // Fetch it back to get the ID
    return (await repository.getUserByEmail(email)) ?? user;
  }

  Future<void> ensureAdminExists() async {
    final admin = await repository.getUserByEmail('admin@bikehub.com');
    if (admin == null) {
      await registerUser(
        name: 'Super Admin',
        email: 'admin@bikehub.com',
        password: 'admin',
        role: 'Admin',
      );
    }
  }
}
