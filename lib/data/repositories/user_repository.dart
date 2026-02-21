import '../database/database_helper.dart';
import '../models/user_model.dart';
import '../../domain/entities/user.dart';

class UserRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<int> insertUser(User user) async {
    final db = await dbHelper.database;
    final model = UserModel(
      id: user.id,
      name: user.name,
      email: user.email,
      passwordHash: user.passwordHash,
      role: user.role,
      createdAt: user.createdAt,
    );
    return await db.insert('users', model.toMap());
  }

  Future<User?> getUserByEmail(String email) async {
    final db = await dbHelper.database;
    final results = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    if (results.isNotEmpty) {
      return UserModel.fromMap(results.first);
    }
    return null;
  }

  Future<List<User>> getAllUsers() async {
    final db = await dbHelper.database;
    final results = await db.query('users');
    return results.map((e) => UserModel.fromMap(e)).toList();
  }
}
