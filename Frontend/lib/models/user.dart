class User {
  final int id;
  final String name;
  final String email;
  final String? profile;
  final String? bio;
  final String role;
  final int? courseCount;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  User({required this.id, required this.name, required this.email, this.profile, this.bio, required this.role, this.courseCount, this.updatedAt, this.createdAt});
  factory User.fromJson(Map<String, dynamic> json){
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      profile: json['profile'],
      bio: json['bio'],
      role: json['role'],
      courseCount: json['course_count'],
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null
    );
  }
}
