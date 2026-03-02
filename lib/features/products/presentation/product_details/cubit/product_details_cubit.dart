import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/product_entity.dart';
import '../../../domain/repository/product_repository.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit(this._repository) : super(const ProductDetailsState());

  final ProductRepository _repository;

  Future<void> loadProduct(int id) async {
    emit(state.copyWith(status: ProductDetailsStatus.loading));

    final result = await _repository.getProduct(id);

    if (isClosed) {
      return;
    }

    result.fold(
      onSuccess: (product) {
        emit(
          state.copyWith(status: ProductDetailsStatus.loaded, product: product),
        );
      },
      onFailure: (error) {
        emit(
          state.copyWith(
            status: ProductDetailsStatus.error,
            errorMessage: error.message ?? 'Failed to load product',
          ),
        );
      },
    );
  }

  void updateQuantity(int quantity) {
    if (quantity >= 1 && quantity <= 99) {
      emit(state.copyWith(quantity: quantity));
    }
  }
}
