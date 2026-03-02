import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/cart_model.dart';
import '../../bloc/cart_bloc.dart';
import 'cart_item_card.dart';
import 'cart_summary.dart';

class CartListView extends StatelessWidget {
  const CartListView(this.cart, {super.key});

  final CartModel cart;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            physics: const ClampingScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: cart.items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = cart.items[index];
              return CartItemCard(
                item: item,
                onQuantityChanged: (qty) => context.read<CartBloc>().add(UpdateQuantity(item, qty)),
                onRemove: () => context.read<CartBloc>().add(RemoveItem(item)),
              );
            },
          ),
        ),
        CartSummary(cart: cart),
      ],
    );
  }
}
