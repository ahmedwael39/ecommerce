import 'package:dio/dio.dart';
import 'package:ecommerce/core/api_constants.dart';
import 'package:ecommerce/features/products/data/data_sources/remote/product_remote_data_source.dart';
import 'package:ecommerce/features/products/data/models/product_response.dart';
import 'package:injectable/injectable.dart';
@LazySingleton(as: ProductRemoteDataSource)
class ProductApiRemoteDataSource implements ProductRemoteDataSource {
  final Dio dio;
  const ProductApiRemoteDataSource(this.dio);
  @override
  Future<ProductResponse> getProducts({String? categoryId}) async {
    try{final response = await dio.get(
      ApiConstants.productsEndpoint,
      queryParameters: categoryId == null ?  null :{'category': categoryId} ,
    );

    return ProductResponse.fromJson(response.data);}catch (exception) {
  String message = 'An error occurred while fetching products.';

  if (exception is DioException) {
    final data = exception.response?.data;

    if (data is Map && data['message'] != null) {
      message = data['message'].toString();
    } else if (data is String) {
      message = data;
    } else if (exception.message != null) {
      message = exception.message!;
    }
  }


  throw Exception(message);
}}
}
