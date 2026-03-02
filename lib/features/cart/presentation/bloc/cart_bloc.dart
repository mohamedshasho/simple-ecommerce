import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../products/domain/entities/product_entity.dart';
import '../../data/models/cart_item_model.dart';
import '../../data/models/cart_model.dart';
import '../../domain/repository/cart_repository.dart';

part 'cart_state.dart';

part 'cart_event.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc({
    required CartRepository cartRepository,
  }) : _cartRepository = cartRepository,
       super(const CartState(cart: CartModel())) {
    on<Load>(_onLoad);
    on<AddItem>(_onAddItem);
    on<RemoveItem>(_onRemoveItem);
    on<UpdateQuantity>(_updateQuantity);
  }

  final CartRepository _cartRepository;

  Future<void> _onLoad(Load event, Emitter<CartState> emit) async {
    emit(state.copyWith(status: CartStatus.loading));

    final cart = _cartRepository.currentCart;
    emit(state.copyWith(cart: cart, status: CartStatus.loaded));

    await emit.onEach(
      _cartRepository.cartStream,
      onData: (CartModel cart) {
        emit(state.copyWith(cart: cart, status: CartStatus.loaded));
      },
      onError: (Object error, StackTrace stackTrace) {
        emit(state.copyWith(error: error.toString(), status: CartStatus.failure));
      },
    );
  }

  Future<void> _onAddItem(AddItem event, Emitter<CartState> emit) async {
    emit(state.copyWith(status: CartStatus.loading));

    await _cartRepository.addToCart(event.product, quantity: event.quantity);
  }

  Future<void> _onRemoveItem(RemoveItem event, Emitter<CartState> emit) async {
    emit(state.copyWith(status: CartStatus.loading));

    await _cartRepository.removeFromCart(event.item);
  }

  Future<void> _updateQuantity(UpdateQuantity event, Emitter<CartState> emit) async {
    emit(state.copyWith(status: CartStatus.loading));

    await _cartRepository.updateQuantity(event.item, event.quantity);
  }
}
