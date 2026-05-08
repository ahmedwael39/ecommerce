import 'package:ecommerce/features/profile/domain/use_cases/get_profile.dart';
import 'package:ecommerce/features/profile/domain/use_cases/update_profile.dart';
import 'package:ecommerce/features/profile/presentation/cubit/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._getProfile, this._updateProfile) : super(ProfileInitial());

  final GetProfile _getProfile;
  final UpdateProfile _updateProfile;

  Future<void> getProfile() async {
    emit(ProfileLoading());
    final result = await _getProfile();
    result.fold(
      (failure) => emit(ProfileError(failure.massage)),
      (profile) => emit(ProfileSuccess(profile)),
    );
  }

  Future<void> updateProfile(UpdateProfileParams params) async {
    emit(ProfileUpdateLoading());
    final result = await _updateProfile(params);
    result.fold(
      (failure) => emit(ProfileUpdateError(failure.massage)),
      (_) => emit(ProfileUpdateSuccess()),
    );
  }
}
