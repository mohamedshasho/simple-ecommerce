import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/product_item_entity.dart';
import '../../../domain/repository/product_repository.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this._repository) : super(const ProductsState());

  final ProductRepository _repository;

  Future<void> fetchData() async {
    emit(state.copyWith(status: ProductsStatus.loading));

    final results = await (_repository.getProducts(), _repository.getCategories()).wait;

    final productsResult = results.$1;
    final categoriesResult = results.$2;

    if (productsResult.isSuccess && categoriesResult.isSuccess) {
      final categories = categoriesResult.dataOrNull ?? const [];
      final products = productsResult.dataOrNull ?? const [];

      emit(
        state.copyWith(status: ProductsStatus.loaded, categories: categories, products: products),
      );
    } else {
      emit(
        state.copyWith(status: ProductsStatus.failure, errorMessage: 'Failed to load data'),
      );
    }
  }

  Future<void> onToggleCategory(String? category) async {
    if (category == state.selectedCategory) {
      // Deselect — clear the category filter
      emit(state.copyWith(selectedCategory: () => null));

      //TODO: Fetch all products with pagination again
      return;
    }

    emit(state.copyWith(selectedCategory: () => category));

    //TODO: Fetch all pagination products with filter
  }
}
