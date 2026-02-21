class User {
  final int? id;
  final String name;
  final String email;
  final String passwordHash;
  final String role; // 'Admin' or 'Staff'
  final DateTime createdAt;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.passwordHash,
    required this.role,
    required this.createdAt,
  });
}
