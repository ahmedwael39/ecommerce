
import 'package:ecommerce/features/home/domin/entities/category.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final List<Category> categories;

  HomeSuccess(this.categories);
  
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}
