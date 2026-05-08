import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/wishlist/data/data_source/wishlist_remote_data_source.dart';
import 'package:ecommerce/features/wishlist/data/models/wishlist_product.dart';
import 'package:ecommerce/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: WishlistRepository)
class WishlistRepositoryImpl implements WishlistRepository {
  final WishlistRemoteDataSource _remote;

  const WishlistRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, List<WishlistProduct>>> getWishlist() async {
    try {
      return Right(await _remote.getWishlist());
    } on RemoteException catch (e) {
      return Left(Failure(e.massage));
    }
  }

  @override
  Future<Either<Failure, List<WishlistProduct>>> addToWishlist(
    String productId,
  ) async {
    try {
      return Right(await _remote.addToWishlist(productId));
    } on RemoteException catch (e) {
      return Left(Failure(e.massage));
    }
  }

  @override
  Future<Either<Failure, List<WishlistProduct>>> removeFromWishlist(
    String productId,
  ) async {
    try {
      return Right(await _remote.removeFromWishlist(productId));
    } on RemoteException catch (e) {
      return Left(Failure(e.massage));
    }
  }
}