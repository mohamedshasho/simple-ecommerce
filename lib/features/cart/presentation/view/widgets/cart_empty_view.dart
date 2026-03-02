import 'package:flutter/material.dart';

import '../../../../../core/extensions/context_extensions.dart';

class CartEmptyView extends StatelessWidget {
  const CartEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: theme.colorScheme.onSurfaceVariant.withValues(alpha: .4),
          ),
          const SizedBox(height: 8),
          Text(
            tr.cart_empty,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            tr.cart_empty_subtitle,
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
