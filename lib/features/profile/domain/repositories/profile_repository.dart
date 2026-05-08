import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/profile/domain/entities/profile.dart';
import 'package:ecommerce/features/profile/domain/use_cases/update_profile.dart';

abstract class ProfileRepository {
  Future<Either<Failure, Profile>> getProfile();
  Future<Either<Failure, Profile>> updateProfile(UpdateProfileParams params);
}
