import 'package:dio/dio.dart';
import 'package:ecommerce/core/api_constants.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/home/data/data_sources/remote/home_remote_data_source.dart';
import 'package:ecommerce/features/home/data/models/category_response.dart';
import 'package:injectable/injectable.dart';
@LazySingleton(as: HomeRemoteDataSource)
class HomeApiRemoteDataSource implements HomeRemoteDataSource {
  final Dio dio;
  HomeApiRemoteDataSource(this.dio);
 @override
Future<CategoryResponse> getCategories() async {
  try {
    print("🚀 API CALL START");

    final response = await dio.get(ApiConstants.categoriesEndpoint);

    print("✅ RESPONSE STATUS: ${response.statusCode}");
    print("📦 RESPONSE DATA: ${response.data}");

    final result = CategoryResponse.fromJson(response.data);

    print("🎯 PARSING DONE");

    return result;
  } catch (exception) {
    print("❌ ERROR: $exception");

    if (exception is DioException) {
      print("❌ DIO RESPONSE: ${exception.response?.data}");
    }

    throw RemoteException("API Failed");
  }
}
}
