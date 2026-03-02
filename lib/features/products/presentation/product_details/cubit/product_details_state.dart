part of 'product_details_cubit.dart';

enum ProductDetailsStatus { initial, loading, loaded, error }

final class ProductDetailsState extends Equatable {
  const ProductDetailsState({
    this.status = ProductDetailsStatus.initial,
    this.product,
    this.quantity = 1,
    this.errorMessage,
  });

  final ProductDetailsStatus status;
  final ProductEntity? product;
  final int quantity;
  final String? errorMessage;

  ProductDetailsState copyWith({
    ProductDetailsStatus? status,
    ProductEntity? product,
    int? quantity,
    String? errorMessage,
  }) {
    return ProductDetailsState(
      status: status ?? this.status,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, product, quantity, errorMessage];
}

extension ProductDetailsStateX on ProductDetailsState {
  double get totalPrice => quantity * (product?.price ?? 0);
}
