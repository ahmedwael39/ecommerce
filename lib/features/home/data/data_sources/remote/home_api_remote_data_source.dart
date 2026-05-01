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
      final response = await dio.get(ApiConstants.categoriesEndpoint);

      final result = CategoryResponse.fromJson(response.data);

      return result;
    } catch (exception) {
      String errorMessage;
      if (exception is DioException) {
        errorMessage = exception.message ?? "API Failed";
      } else {
        errorMessage = "Unexpected error occurred";
      }

      throw RemoteException(errorMessage);
    }
  }
}
