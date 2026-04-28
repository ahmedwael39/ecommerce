import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/domin/entities/user.dart';
import 'package:ecommerce/features/auth/domin/repositories/auth_repo_interface.dart';
import 'package:injectable/injectable.dart';
@singleton
class Register {
  final AuthRepoInterface _authRepoInterface;
   const Register(this._authRepoInterface);
  Future<Either<User, Failure>> call(RegisterRequest request) async {
      return await _authRepoInterface.register(request);
}
}
