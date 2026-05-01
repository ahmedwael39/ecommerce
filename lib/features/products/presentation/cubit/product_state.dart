import 'package:ecommerce/features/products/domin/entities/Product.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  final List<Product> products;

  ProductSuccess(this.products);
}

class ProductFailure extends ProductState {
  final String errorMessage;

  ProductFailure(this.errorMessage);
}

class ProductQuantityChanged extends ProductState {}
