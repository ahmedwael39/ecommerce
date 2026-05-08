import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/wishlist/data/models/wishlist_product.dart';
import 'package:ecommerce/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class RemoveFromWishlist {
  final WishlistRepository _repo;
  RemoveFromWishlist(this._repo);
  Future<Either<Failure, List<WishlistProduct>>> call(String productId) =>
      _repo.removeFromWishlist(productId);
}