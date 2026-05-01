import 'package:ecommerce/features/home/domin/use_cases/get_category.dart';
import 'package:ecommerce/features/home/presentation/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.getCategory}) : super(HomeInitial()) {
    fetchCategories();
  }
  final GetCategory getCategory;
  Future<void> fetchCategories() async {
    emit(HomeLoading());
    final result = await getCategory();
    result.fold(
      (failure) => emit(HomeError(failure.massage)),
      (categories) => emit(HomeSuccess(categories)),
    );
  }
}
