import 'package:dio/dio.dart';
import 'package:ecommerce/core/api_constants.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  @singleton
  Dio get dio => Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      receiveDataWhenStatusError: true,
    ),
  );
  @preResolve
  Future<SharedPreferences> get sharedPref => SharedPreferences.getInstance();
}
