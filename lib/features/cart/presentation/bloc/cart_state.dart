part of 'cart_bloc.dart';

enum CartStatus { initial, loading, loaded, failure }

final class CartState extends Equatable {
  const CartState({
    this.status = CartStatus.initial,
    required this.cart,
    this.error,
  });

  final CartStatus status;
  final CartModel cart;
  final String? error;

  CartState copyWith({
    CartStatus? status,
    CartModel? cart,
    String? error,
  }) {
    return CartState(
      status: status ?? this.status,
      cart: cart ?? this.cart,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, cart, error];
}
