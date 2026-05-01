import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/products/data/data_sources/remote/product_remote_data_source.dart';
import 'package:ecommerce/features/products/data/mappers/product_mapper.dart';
import 'package:ecommerce/features/products/domin/entities/Product.dart';
import 'package:ecommerce/features/products/domin/repositories/repo_product_inter.dart';
import 'package:injectable/injectable.dart';
@LazySingleton(as: RepoProductInter)
class RepoProductImpl implements RepoProductInter {
  final ProductRemoteDataSource remote;
  const RepoProductImpl(this.remote);
  @override
  Future<Either<Failure, List<Product>>> getProducts({
    String? categoryId,
  }) async {
    try {
      final response = await remote.getProducts(categoryId: categoryId);
      final products = response.data
          .map((productModel) => productModel.toproduct)
          .toList();
      return Right(products);
    } on RemoteException catch (exception) {
      return Left(Failure(exception.massage));
    }
  }
}
