import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/product_details_cubit.dart';

class ProductQuantitySelector extends StatelessWidget {
  const ProductQuantitySelector({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final quantity = context.select((ProductDetailsCubit cubit) => cubit.state.quantity);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outline),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SelectorButton(
            icon: Icons.remove,
            onTap: quantity > 1
                ? () => context.read<ProductDetailsCubit>().updateQuantity(quantity - 1)
                : null,
            colorScheme: theme.colorScheme,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '$quantity',
              style: theme.textTheme.titleSmall,
            ),
          ),
          _SelectorButton(
            icon: Icons.add,
            onTap: quantity < 99 ? () => context.read<ProductDetailsCubit>().updateQuantity(quantity + 1) : null,
            colorScheme: theme.colorScheme,
          ),
        ],
      ),
    );
  }
}

class _SelectorButton extends StatelessWidget {
  const _SelectorButton({
    required this.icon,
    required this.onTap,
    required this.colorScheme,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Icon(
          icon,
          size: 20,
          color: onTap != null ? colorScheme.primary : colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
