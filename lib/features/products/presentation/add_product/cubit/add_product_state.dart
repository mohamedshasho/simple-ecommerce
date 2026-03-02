part of 'add_product_cubit.dart';

enum AddProductStatus { initial, loading, success, error }

final class AddProductState extends Equatable {
  const AddProductState({
    this.status = AddProductStatus.initial,
    this.errorMessage,
  });

  final AddProductStatus status;
  final String? errorMessage;

  AddProductState copyWith({
    AddProductStatus? status,
    String? errorMessage,
  }) {
    return AddProductState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}

extension AddProductStatusX on AddProductStatus {
  bool get isInitial => this == AddProductStatus.initial;

  bool get isLoading => this == AddProductStatus.loading;

  bool get isSuccess => this == AddProductStatus.success;

  bool get isError => this == AddProductStatus.error;
}
