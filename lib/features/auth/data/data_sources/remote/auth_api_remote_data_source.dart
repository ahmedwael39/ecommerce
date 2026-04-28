import 'package:dio/dio.dart';
import 'package:ecommerce/core/api_constants.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/login_response.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/data/models/register_response.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: AuthRemoteDataSource)
class AuthApiRemoteDataSource implements AuthRemoteDataSource {
  final Dio _dio;

  AuthApiRemoteDataSource(this._dio);

  @override
  Future<RegisterResponse> register(RegisterRequest request) async {
    try {
      final response = await _dio.post(
        ApiConstants.registerEndpoint,
        data: request.tojson(),
      );
      return RegisterResponse.fromJson(response.data);
    } catch (exception) {
      String? massage;
      if (exception is DioException) {
        massage = exception.response?.data['massage'];
      }
      throw RemoteException(massage ?? 'Failed to Register..');
    }
  }

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await _dio.post(
        ApiConstants.loginEndpoint,
        data: request.tojson(),
      );
      return LoginResponse.fromJson(response.data);
    } catch (exception) {
      String? massage;
      if (exception is DioException) {
        massage = exception.response?.data['massage'];
      }
      throw RemoteException(massage ?? 'Failed to Login..');
    }
  }
}
