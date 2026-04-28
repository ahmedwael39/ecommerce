import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/domin/entities/user.dart';


abstract class AuthRepoInterface {

     
  Future<Either<User,Failure>> register(RegisterRequest request) ;
  

  Future<Either<User,Failure>> login(LoginRequest request) ;
}
