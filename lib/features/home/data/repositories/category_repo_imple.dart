import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/home/data/data_sources/remote/home_remote_data_source.dart';
import 'package:ecommerce/features/home/data/mappers/category_mapper.dart';
import 'package:ecommerce/features/home/domin/entities/category.dart';
import 'package:ecommerce/features/home/domin/repositories/category_repo_inter.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CategoryRepoInter)
class CategoryRepoImple implements CategoryRepoInter {
  final HomeRemoteDataSource homeRemote;
  const CategoryRepoImple(this.homeRemote);
  @override
  Future<Either<Failure, List<Category>>> getCategories() async {
    try {
      final response = await homeRemote.getCategories();
      final categories = response.data
          .map((categoryModel) => categoryModel.toCategory)
          .toList();
      return Right(categories);
    } on RemoteException catch (exception) {
      return Left(Failure(exception.massage));
    }
  }
}
