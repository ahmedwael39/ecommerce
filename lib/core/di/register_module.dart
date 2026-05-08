import 'package:dio/dio.dart';
import 'package:ecommerce/core/api_constants.dart';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  @singleton
  Dio get dio {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        receiveDataWhenStatusError: true,
      ),
    );

  dio.interceptors.add(
  InterceptorsWrapper(
    onRequest: (options, handler) async {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(CacheConstants.tokenKey);

      if (token != null && token.isNotEmpty) {
        options.headers[ApiConstants.tokenHeaderKey] = token; // ✅ 'token' مش 'Authorization'
      }

      handler.next(options);
    },
  ),
);

    return dio;
  }

  @preResolve
  Future<SharedPreferences> get sharedPref => SharedPreferences.getInstance();
}
