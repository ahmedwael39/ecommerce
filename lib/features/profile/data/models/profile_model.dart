import 'package:ecommerce/features/profile/domain/entities/profile.dart';

class ProfileModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role;

  const ProfileModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    id: json['_id'] ?? '',
    name: json['name'] ?? '',
    email: json['email'] ?? '',
    phone: json['phone'] ?? '',
    role: json['role'] ?? '',
  );

  Profile get toEntity =>
      Profile(id: id, name: name, email: email, phone: phone, role: role);
}
