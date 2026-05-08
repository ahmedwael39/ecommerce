import 'package:equatable/equatable.dart';

class Profile extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role;

  const Profile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
  });

  @override
  List<Object?> get props => [id];
}
