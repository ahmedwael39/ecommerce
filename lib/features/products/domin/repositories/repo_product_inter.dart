import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/products/domin/entities/Product.dart';

abstract class RepoProductInter {
  Future<Either<Failure ,List<Product>>>getProducts({String? categoryId});
}
