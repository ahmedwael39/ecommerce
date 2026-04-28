import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/errors/failure.dart';
import 'package:ecommerce/features/home/domin/entities/category.dart';

abstract class CategoryRepoInter {
  Future<Either<Failure, List<Category>>> getCategories();
}
