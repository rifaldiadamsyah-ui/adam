class UserModel {
  final int id;
  final String name;
  final String email;
  final String role;
  final String branch;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.role = 'Staff Penjualan',
    this.branch = 'Cabang Utama',
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic> ? json['data'] : json;
    return UserModel(
      id: data['id'] ?? 0,
      name: data['name'] ?? 'User',
      email: data['email'] ?? '-',
      role: data['role'] ?? 'Staff Penjualan',
      branch: data['branch'] ?? 'Cabang Utama',
    );
  }
}