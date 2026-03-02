part of 'products_cubit.dart';

enum ProductsStatus { initial, loading, loaded, failure }

final class ProductsState extends Equatable {
  const ProductsState({
    this.status = ProductsStatus.initial,
    this.products = const [],
    this.categories = const [],
    this.selectedCategory,
    this.errorMessage,
  });

  final ProductsStatus status;
  final List<ProductItemEntity> products;
  final List<String> categories;
  final String? selectedCategory;
  final String? errorMessage;

  ProductsState copyWith({
    ProductsStatus? status,
    List<ProductItemEntity>? products,
    List<String>? categories,
    String? Function()? selectedCategory,
    String? errorMessage,
  }) {
    return ProductsState(
      status: status ?? this.status,
      products: products ?? this.products,
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory != null ? selectedCategory() : this.selectedCategory,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    products,
    categories,
    selectedCategory,
    errorMessage,
  ];
}
