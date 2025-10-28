class UserModel {
  final String id;
  final String name;
  final String email;
  final String department;
  final String avatarUrl;
  String bio;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.department = '',
    this.avatarUrl = '',
    this.bio = '',
  });
}
