import 'package:equatable/equatable.dart';

import '../../../products/domain/entities/product_item_entity.dart';

final class CartItemModel extends Equatable {
  const CartItemModel({
    required this.product,
    required this.quantity,
  });

  final ProductItemEntity product;
  final int quantity;

  double get totalPrice => product.price * quantity;

  CartItemModel copyWith({int? quantity}) {
    return CartItemModel(
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [product, quantity];
}
