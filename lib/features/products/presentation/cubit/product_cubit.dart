import 'package:ecommerce/features/products/domin/use_cases/products_use_case.dart';
import 'package:ecommerce/features/products/presentation/cubit/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this.productsUseCase) : super(ProductInitial());
  final ProductsUseCase productsUseCase;
  int productQuantity = 1;

  Future<void> getProducts({String? categoryId}) async {
    emit(ProductLoading());
    final result = await productsUseCase(categoryId: categoryId);
    result.fold((failure) => emit(ProductFailure(failure.massage)), (products) {
      emit(ProductSuccess(products));
    });
  }
  void changeProductQuantity(int quantity) {
    productQuantity = quantity;
    emit(ProductQuantityChanged());
  }
}
