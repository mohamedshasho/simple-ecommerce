import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/extensions/context_extensions.dart';
import '../../../../../../core/theme/color_schemes.dart';
import '../../../../../cart/presentation/bloc/cart_bloc.dart';
import '../../cubit/product_details_cubit.dart';

class AddToCartBar extends StatelessWidget {
  const AddToCartBar({super.key});

  void _onAddToCart(BuildContext context) {
    final state = context.read<ProductDetailsCubit>().state;
    final product = state.product;

    if (product == null) {
      return;
    }

    context.read<CartBloc>().add(AddItem(product, quantity: state.quantity));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr;

    final totalPrice = context.select(
      (ProductDetailsCubit cubit) => cubit.state.totalPrice,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .08),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            _TotalPrice(total: totalPrice),
            const SizedBox(width: 20),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _onAddToCart(context),
                icon: const Icon(Icons.shopping_cart_outlined),
                label: Text(tr.product_add_to_cart),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TotalPrice extends StatelessWidget {
  const _TotalPrice({required this.total});

  final double total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(tr.cart_total, style: theme.textTheme.bodySmall),
        Text(
          '\$${total.toStringAsFixed(2)}',
          style: theme.textTheme.titleMedium?.copyWith(
            color: MifakColors.priceColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
