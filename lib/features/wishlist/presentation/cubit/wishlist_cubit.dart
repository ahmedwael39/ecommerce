import 'package:ecommerce/features/wishlist/data/models/wishlist_product.dart';
import 'package:ecommerce/features/wishlist/domain/use_cases/add_to_wishlist.dart';
import 'package:ecommerce/features/wishlist/domain/use_cases/get_wishlist.dart';
import 'package:ecommerce/features/wishlist/domain/use_cases/remove_from_wishlist.dart';
import 'package:ecommerce/features/wishlist/presentation/cubit/wishlist_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit(
    this._getWishlist,
    this._addToWishlist,
    this._removeFromWishlist,
  ) : super(WishlistInitial());

  final GetWishlist _getWishlist;
  final AddToWishlist _addToWishlist;
  final RemoveFromWishlist _removeFromWishlist;

  List<WishlistProduct> _wishlistProducts = [];

  List<WishlistProduct> get wishlistProducts => _wishlistProducts;

  Future<void> getWishlist() async {
    emit(WishlistLoading());

    final result = await _getWishlist();

    result.fold(
      (failure) => emit(WishlistError(failure.massage)),
      (products) {
        _wishlistProducts = products;

        emit(WishlistSuccess(List.from(products)));
      },
    );
  }

  Future<void> toggleWishlist(String productId) async {
    emit(WishlistToggleLoading(productId));

    final isExist = _wishlistProducts.any(
      (product) => product.id == productId,
    );

    if (isExist) {
      final result = await _removeFromWishlist(productId);

      result.fold(
        (failure) => emit(WishlistError(failure.massage)),
        (products) {
          _wishlistProducts = products;

          emit(WishlistSuccess(List.from(products)));
        },
      );
    } else {
      final result = await _addToWishlist(productId);

      result.fold(
        (failure) => emit(WishlistError(failure.massage)),
        (products) {
          _wishlistProducts = products;

          emit(WishlistSuccess(List.from(products)));
        },
      );
    }
  }

  bool isInWishlist(String productId) {
    return _wishlistProducts.any(
      (product) => product.id == productId,
    );
  }
}