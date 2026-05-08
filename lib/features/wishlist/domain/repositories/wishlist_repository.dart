import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/wishlist/data/models/wishlist_product.dart';

abstract class WishlistRepository {
  Future<Either<Failure, List<WishlistProduct>>> getWishlist();

  Future<Either<Failure, List<WishlistProduct>>> addToWishlist(
    String productId,
  );

  Future<Either<Failure, List<WishlistProduct>>> removeFromWishlist(
    String productId,
  );
}