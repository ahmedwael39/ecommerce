import 'package:ecommerce/features/wishlist/data/models/wishlist_product.dart';
import 'package:equatable/equatable.dart';


abstract class WishlistState extends Equatable {
  @override
  List<Object?> get props => [];
}

class WishlistInitial extends WishlistState {}

class WishlistLoading extends WishlistState {}

class WishlistToggleLoading extends WishlistState {
  final String productId;

  WishlistToggleLoading(this.productId);

  @override
  List<Object?> get props => [productId];
}

class WishlistSuccess extends WishlistState {
  final List<WishlistProduct> products;

  WishlistSuccess(this.products);

  @override
  List<Object?> get props => [products];
}

class WishlistError extends WishlistState {
  final String message;

  WishlistError(this.message);

  @override
  List<Object?> get props => [message];
}