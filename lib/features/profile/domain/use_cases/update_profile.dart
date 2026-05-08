import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/profile/domain/entities/profile.dart';
import 'package:ecommerce/features/profile/domain/repositories/profile_repository.dart';
import 'package:injectable/injectable.dart';

class UpdateProfileParams {
  final String? name;
  final String? email;
  final String? phone;
  final String? password;

  const UpdateProfileParams({this.name, this.email, this.phone, this.password});
}

@injectable
class UpdateProfile {
  final ProfileRepository _repo;
  UpdateProfile(this._repo);

  Future<Either<Failure, Profile>> call(UpdateProfileParams params) =>
      _repo.updateProfile(params);
}
