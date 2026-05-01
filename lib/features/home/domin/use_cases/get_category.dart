import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/home/domin/entities/category.dart';
import 'package:ecommerce/features/home/domin/repositories/category_repo_inter.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetCategory {
  final CategoryRepoInter repository;
  const GetCategory(this.repository);

  Future<Either<Failure, List<Category>>> call() => repository.getCategories();
}
