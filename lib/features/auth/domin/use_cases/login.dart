import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/domin/repositories/auth_repo_interface.dart';
import 'package:injectable/injectable.dart';

@singleton
class Login {
  final AuthRepoInterface _authRepoInterface;
  const Login(this._authRepoInterface);
  Future call(LoginRequest request) async {
    return await _authRepoInterface.login(request);
  }
}
