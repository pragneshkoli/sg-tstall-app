class User {
  final String id;
  final String username;
  final String name;
  final String role;
  final String token;

  User({
    required this.id,
    required this.username,
    required this.name,
    required this.role,
    required this.token,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? '',
      username: json['username'] ?? '',
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      token: json['token'] ?? '',
    );
  }
}
