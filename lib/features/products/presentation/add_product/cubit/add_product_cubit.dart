import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/repository/product_repository.dart';

part 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit(this._repository) : super(const AddProductState());

  final ProductRepository _repository;

  Future<void> submit({
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
  }) async {

    emit(state.copyWith(status: AddProductStatus.loading));

    final result = await _repository.addProduct(
      title: title,
      price: price,
      description: description,
      category: category,
      image: image,
    );

    result.fold(
      onSuccess: (_) {
        emit(state.copyWith(status: AddProductStatus.success));
      },
      onFailure: (error) {
        emit(
          state.copyWith(
            status: AddProductStatus.error,
            errorMessage: error.message ?? 'Failed to add product',
          ),
        );
      },
    );
  }
}
