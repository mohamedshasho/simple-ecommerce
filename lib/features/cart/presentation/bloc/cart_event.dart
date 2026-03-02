part of 'cart_bloc.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

final class Load extends CartEvent {
  const Load();
}

final class AddItem extends CartEvent {
  const AddItem(this.product, {this.quantity = 1});

  final ProductEntity product;
  final int quantity;

  @override
  List<Object?> get props => [product, quantity];
}

final class RemoveItem extends CartEvent {
  const RemoveItem(this.item);

  final CartItemModel item;

  @override
  List<Object?> get props => [item];
}

final class UpdateQuantity extends CartEvent {
  const UpdateQuantity(this.item, this.quantity);

  final CartItemModel item;
  final int quantity;

  @override
  List<Object?> get props => [item, quantity];
}
