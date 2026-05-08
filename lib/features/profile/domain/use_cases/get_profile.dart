import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/profile/domain/entities/profile.dart';
import 'package:ecommerce/features/profile/domain/repositories/profile_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProfile {
  final ProfileRepository _repo;
  GetProfile(this._repo);

  Future<Either<Failure, Profile>> call() => _repo.getProfile();
}
