import 'package:ecommerce/core/api_constants.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/auth/data/data_sources/local/auth_local_data_sources.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@Singleton(as: AuthLocalDataSources)
class AuthSharedPrefDataSource implements AuthLocalDataSources {
  final SharedPreferences sharedPref;

  AuthSharedPrefDataSource(this.sharedPref);
  @override
  Future<void> savetoken(String token) async {
    try {
      await sharedPref.setString(CacheConstants.tokenKey, token);
    } catch (exception) {
      throw const LocalException('Failed to savetoken..');
    }
  }

  @override
  Future<String> gettoken(String token) async {
    try {
      return sharedPref.getString(CacheConstants.tokenKey)!;
    } catch (exception) {
      throw const LocalException('Failed to gettoken..');
    }
  }
}
