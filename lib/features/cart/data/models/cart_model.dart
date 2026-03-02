import 'package:equatable/equatable.dart';

import 'cart_item_model.dart';

final class CartModel extends Equatable {
  const CartModel({this.items = const []});

  final List<CartItemModel> items;

  @override
  List<Object?> get props => [items];
}

extension CartModelExtension on CartModel {
  double get totalPrice => items.fold(0, (sum, item) => sum + item.totalPrice);

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  bool get isEmpty => items.isEmpty;
}
