import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/products/domin/entities/Product.dart';
import 'package:ecommerce/features/products/domin/repositories/repo_product_inter.dart';
import 'package:injectable/injectable.dart';
@lazySingleton
class ProductsUseCase {
  final RepoProductInter repoProductInter;

  ProductsUseCase(this.repoProductInter);

  Future<Either<Failure, List<Product>>> call({String? categoryId}) async {
    return await repoProductInter.getProducts(categoryId: categoryId);
  }
}
