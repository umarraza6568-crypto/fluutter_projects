import 'package:ecommerce_practice_project/features/products/domain/repository/prouct_repository.dart';
import 'package:ecommerce_practice_project/features/products/presentation/Cubit/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this._repository) : super(ProductInitial());

  final ProuctRepository _repository;

  Future<void> loadProduct() async {
    emit(const ProductLoading());

    try {
      final products = await _repository.getProducts();
      emit(ProductLoaded(products));
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(ProductError("Unable to load product error "));
    }
  }
}
