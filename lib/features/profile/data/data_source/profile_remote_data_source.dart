import 'package:ecommerce/features/profile/data/models/profile_model.dart';
import 'package:ecommerce/features/profile/domain/use_cases/update_profile.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile();
  Future<ProfileModel> updateProfile(UpdateProfileParams params);
}