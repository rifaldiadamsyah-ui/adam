class UserModel {
  final int id;
  final String name;
  final String email;
  final String role;
  final String? branch;
  final String? createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.role = 'Staff Penjualan',
    this.branch,
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Mendukung format response langsung atau dibungkus key 'data'
    final data = json['data'] is Map<String, dynamic> ? json['data'] : json;
    return UserModel(
      id: data['id'] ?? 0,
      name: data['name'] ?? 'User',
      email: data['email'] ?? '-',
      role: data['role'] ?? 'Sales Executive',
      branch: data['branch'] ?? 'Cabang Utama',
      createdAt: data['created_at'],
    );
  }
}