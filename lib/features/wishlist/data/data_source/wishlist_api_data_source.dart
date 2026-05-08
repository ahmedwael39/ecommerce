import 'package:dio/dio.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/wishlist/data/data_source/wishlist_remote_data_source.dart';
import 'package:ecommerce/features/wishlist/data/models/wishlist_product.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: WishlistRemoteDataSource)
class WishlistApiDataSource implements WishlistRemoteDataSource {
  final Dio _dio;

  const WishlistApiDataSource(this._dio);

  @override
  Future<List<WishlistProduct>> getWishlist() async {
    try {
      final response = await _dio.get('wishlist');

      final data = response.data['data'] as List;

      return data
          .map(
            (e) => WishlistProduct.fromJson(e),
          )
          .toList();
    } catch (e) {
      String? message;

      if (e is DioException) {
        message = e.response?.data['message'];
      }

      throw RemoteException(
        message ?? 'Failed to get wishlist',
      );
    }
  }

  @override
  Future<List<WishlistProduct>> addToWishlist(
    String productId,
  ) async {
    try {
      await _dio.post(
        'wishlist',
        data: {'productId': productId},
      );

      return await getWishlist();
    } catch (e) {
      String? message;

      if (e is DioException) {
        message = e.response?.data['message'];
      }

      throw RemoteException(
        message ?? 'Failed to add to wishlist',
      );
    }
  }

  @override
  Future<List<WishlistProduct>> removeFromWishlist(
    String productId,
  ) async {
    try {
      await _dio.delete('wishlist/$productId');

      return await getWishlist();
    } catch (e) {
      String? message;

      if (e is DioException) {
        message = e.response?.data['message'];
      }

      throw RemoteException(
        message ?? 'Failed to remove from wishlist',
      );
    }
  }
}