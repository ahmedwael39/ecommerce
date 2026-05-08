import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:ecommerce/features/profile/domain/entities/profile.dart';
import 'package:ecommerce/features/profile/domain/repositories/profile_repository.dart';
import 'package:ecommerce/features/profile/domain/use_cases/update_profile.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _remote;
  const ProfileRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, Profile>> getProfile() async {
    try {
      final model = await _remote.getProfile();
      return Right(model.toEntity);
    } on RemoteException catch (e) {
      return Left(Failure(e.massage));
    }
  }

  @override
  Future<Either<Failure, Profile>> updateProfile(
    UpdateProfileParams params,
  ) async {
    try {
      final model = await _remote.updateProfile(params);
      return Right(model.toEntity);
    } on RemoteException catch (e) {
      return Left(Failure(e.massage));
    }
  }
}
