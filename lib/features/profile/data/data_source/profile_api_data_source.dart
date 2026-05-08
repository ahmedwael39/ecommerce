import 'package:dio/dio.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:ecommerce/features/profile/data/models/profile_model.dart';
import 'package:ecommerce/features/profile/domain/use_cases/update_profile.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProfileRemoteDataSource)
class ProfileApiDataSource implements ProfileRemoteDataSource {
  final Dio _dio;
  const ProfileApiDataSource(this._dio);

  @override
  Future<ProfileModel> getProfile() async {
    try {
      final response = await _dio.get('users/getMe');
      return ProfileModel.fromJson(response.data['data']);
    } catch (e) {
      String? message;
      if (e is DioException) message = e.response?.data['message'];
      throw RemoteException(message ?? 'Failed to get profile');
    }
  }

  @override
  Future<ProfileModel> updateProfile(UpdateProfileParams params) async {
    try {
      final data = <String, dynamic>{};
      if (params.name != null) data['name'] = params.name;
      if (params.email != null) data['email'] = params.email;
      if (params.phone != null) data['phone'] = params.phone;
      if (params.password != null) data['password'] = params.password;

      final response = await _dio.put('users/updateMe', data: data);
      print("🔥 UPDATE RESPONSE: ${response.data}");
      return ProfileModel.fromJson(response.data['user']);
    } catch (e) {
      if (e is DioException) {
        print("🔥 UPDATE ERROR STATUS: ${e.response?.statusCode}");
        print("🔥 UPDATE ERROR DATA: ${e.response?.data}");
        print("🔥 UPDATE REQUEST DATA: ${e.requestOptions.data}");
      }
      String? message;
      if (e is DioException) message = e.response?.data['message'];
      throw RemoteException(message ?? 'Failed to update profile');
    }
  }
}
