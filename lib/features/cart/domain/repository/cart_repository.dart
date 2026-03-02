import '../../../products/domain/entities/product_entity.dart';
import '../../data/models/cart_item_model.dart';
import '../../data/models/cart_model.dart';

abstract interface class CartRepository {
  Stream<CartModel> get cartStream;

  CartModel get currentCart;

  Future<void> addToCart(
    ProductEntity product, {
    int quantity = 1,
  });

  Future<void> removeFromCart(CartItemModel item);

  Future<void> updateQuantity(CartItemModel item, int quantity);

  Future<void> clearCart();

  void dispose();
}
