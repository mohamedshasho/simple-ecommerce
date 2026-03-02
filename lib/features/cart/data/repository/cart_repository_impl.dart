import 'dart:async';

import '../../../products/domain/entities/product_entity.dart';
import '../../domain/repository/cart_repository.dart';
import '../models/cart_item_model.dart';
import '../models/cart_model.dart';

final class CartRepositoryImpl implements CartRepository {
  CartRepositoryImpl();

  CartModel _cart = const CartModel();
  final _controller = StreamController<CartModel>.broadcast();

  @override
  Stream<CartModel> get cartStream => _controller.stream;

  @override
  CartModel get currentCart => _cart;

  @override
  Future<void> addToCart(
    ProductEntity product, {
    int quantity = 1,
  }) async {
    await Future<void>.delayed(const Duration(seconds: 1));

    final items = List<CartItemModel>.from(_cart.items);
    final index = items.indexWhere((e) => e.product.id == product.id);
    if (index != -1) {
      items[index] = items[index].copyWith(
        quantity: items[index].quantity + quantity,
      );
    } else {
      items.add(CartItemModel(product: product.toItemEntity, quantity: quantity));
    }
    _updateLocal(items);
  }

  @override
  Future<void> removeFromCart(CartItemModel item) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));

    final items = List<CartItemModel>.from(_cart.items)..remove(item);
    _updateLocal(items);
  }

  @override
  Future<void> updateQuantity(CartItemModel item, int quantity) async {
    if (quantity <= 0) {
      return removeFromCart(item);
    }

    await Future<void>.delayed(const Duration(milliseconds: 500));

    final items = List<CartItemModel>.from(_cart.items);
    final index = items.indexOf(item);
    if (index == -1) {
      throw StateError('Item not found in cart');
    }

    items[index] = item.copyWith(quantity: quantity);
    _updateLocal(items);
  }

  @override
  Future<void> clearCart() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _updateLocal([]);
  }

  void _updateLocal(List<CartItemModel> items) {
    _cart = CartModel(items: items);
    _controller.add(_cart);
  }

  @override
  void dispose() {
    _controller.close();
  }
}
