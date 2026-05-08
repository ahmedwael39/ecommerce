

import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/wishlist/data/models/wishlist_product.dart';
import 'package:ecommerce/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetWishlist {
  final WishlistRepository _repo;
  GetWishlist(this._repo);
  Future<Either<Failure, List<WishlistProduct>>> call() => _repo.getWishlist();
}