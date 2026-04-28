class RegisterRequest {
  final String name;
  final String email;
  final String password;
  final String repassword;
  final String phone;
  const RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
    required this.repassword,
    required this.phone,
  });

  Map<String, dynamic> tojson() => {
    "name": name,
    "email": email,
    "password": password,
    "rePassword": repassword,
    "phone": phone,
  };
}
