import 'package:flutter/material.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/theme/color_schemes.dart';
import '../../../../../core/widgets/custom_snack_bar.dart';
import '../../../data/models/cart_model.dart';

class CartSummary extends StatelessWidget {
  const CartSummary({super.key, required this.cart});

  final CartModel cart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr;

    return Container(
      padding: const EdgeInsets.all(20),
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
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          spacing: 8,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  tr.cart_total,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$${cart.totalPrice.toStringAsFixed(2)}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: MifakColors.priceColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () => CustomSnackBar.show(
                context,
                message: tr.cart_checkout_soon,
                type: CustomSnackBarType.warning,
              ),
              child: Text(tr.cart_checkout),
            ),
          ],
        ),
      ),
    );
  }
}
