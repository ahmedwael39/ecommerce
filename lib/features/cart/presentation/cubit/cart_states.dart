import 'package:ecommerce/features/cart/domain/entities/cart.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class AddToCartLoading extends CartState {}

class AddToCartSuccess extends CartState {}

class AddToCartError extends CartState {
  final String message;

  AddToCartError(this.message);
}

class GetCartLoading extends CartState {}

class GetCartSuccess extends CartState {
  final Cart cart;

  GetCartSuccess(this.cart);
}

class GetCartError extends CartState {
  final String message;

  GetCartError(this.message);
}

class UpdateProductQuantityLoading extends CartState {}

class UpdateProductQuantitySuccess extends CartState {}

class UpdateProductQuantityError extends CartState {
  final String message;

  UpdateProductQuantityError(this.message);
}

class DeleteFromCartLoading extends CartState {}

class DeleteFromCartSuccess extends CartState {}

class DeleteFromCartError extends CartState {
  final String message;

  DeleteFromCartError(this.message);
}
