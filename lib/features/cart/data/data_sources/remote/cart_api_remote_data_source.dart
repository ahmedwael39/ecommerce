import 'package:dio/dio.dart';
import 'package:ecommerce/core/api_constants.dart';

import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/cart/data/data_sources/remote/cart_remote_data_source.dart';
import 'package:ecommerce/features/cart/data/models/cart_response.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CartRemoteDataSource)
class CartAPIRemoteDataSource implements CartRemoteDataSource {
  final Dio _dio;

  const CartAPIRemoteDataSource(this._dio);

  @override
  Future<void> addToCart(String productId) async {
    try {
      await _dio.post(
        ApiConstants.cartEndpoint,
        data: {'productId': productId},
      );
   } catch (exception) {
  String? message;
  if (exception is DioException) {
    print("🔥 STATUS: ${exception.response?.statusCode}");
    print("🔥 DATA: ${exception.response?.data}");
    print("🔥 HEADERS SENT: ${exception.requestOptions.headers}");
    message = exception.response?.data['message'];
  }
  throw RemoteException(message ?? 'Failed to add product to cart');
}
  }

  @override
  @override
  Future<CartResponse> getCart() async {
    try {
      final response = await _dio.get(ApiConstants.cartEndpoint);
      return CartResponse.fromJson(response.data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message ?? 'Failed to get cart');
    }
  }

  @override
  Future<CartResponse> updateProductQuantity(
    String productId,
    int quantity,
  ) async {
    try {
      final response = await _dio.put(
        '${ApiConstants.cartEndpoint}/$productId',
        data: {'count': '$quantity'},
      );
      return CartResponse.fromJson(response.data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message ?? 'Failed to update product quantity');
    }
  }

  @override
  Future<CartResponse> deleteFromCart(String productId) async {
    try {
      final response = await _dio.delete(
        '${ApiConstants.cartEndpoint}/$productId',
      );
      return CartResponse.fromJson(response.data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message ?? 'Failed to delete product from cart');
    }
  }
}
