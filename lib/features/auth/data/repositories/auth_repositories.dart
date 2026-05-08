import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/auth/data/data_sources/local/auth_local_data_sources.dart';
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:ecommerce/features/auth/data/mapper/mappers.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/domin/entities/user.dart';
import 'package:ecommerce/features/auth/domin/repositories/auth_repo_interface.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: AuthRepoInterface)
class AuthRepositories implements AuthRepoInterface {
  final AuthRemoteDataSource remote;
  final AuthLocalDataSources local;

  AuthRepositories(this.remote, this.local);

  @override
  Future<Either<User, Failure>> register(RegisterRequest request) async {
    try {
      final response = await remote.register(request);
      await local.savetoken(response.token);
      return Left(response.user.toEntite);
    } on Exceptions catch (exception) {
      return Right(Failure(exception.massage));
    }
  }

  @override
  Future<Either<User, Failure>> login(LoginRequest request) async {
    try {
      final response = await remote.login(request);
      await local.savetoken(response.token);
      return Left(response.user.toEntite);
    } on Exceptions catch (exception) {
      return Right(Failure(exception.massage));
    }
  }
}
