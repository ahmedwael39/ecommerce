import 'package:ecommerce/features/wishlist/data/models/wishlist_product.dart';

abstract class WishlistRemoteDataSource {
  Future<List<WishlistProduct>> getWishlist();

  Future<List<WishlistProduct>> addToWishlist(
    String productId,
  );

  Future<List<WishlistProduct>> removeFromWishlist(
    String productId,
  );
}