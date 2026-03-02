import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/color_schemes.dart';
import '../../../data/models/cart_item_model.dart';
import 'cart_item_quantity_control.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    super.key,
    required this.item,
    required this.onQuantityChanged,
    required this.onRemove,
  });

  final CartItemModel item;
  final ValueChanged<int> onQuantityChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: .start,
          children: [
            _ProductImage(imageUrl: item.product.image),
            const SizedBox(width: 6),
            Expanded(
              child: _ProductInfo(
                item: item,
                onQuantityChanged: onQuantityChanged,
              ),
            ),
            IconButton(
              onPressed: onRemove,
              icon: Icon(Icons.delete, size: 18, color: theme.colorScheme.error),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  const _ProductImage({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 80,
        height: 80,
        color: Colors.white,
        padding: const EdgeInsets.all(8),
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.contain,
          errorWidget: (_, _, _) => const Icon(
            Icons.image_not_supported_outlined,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}

class _ProductInfo extends StatelessWidget {
  const _ProductInfo({
    required this.item,
    required this.onQuantityChanged,
  });

  final CartItemModel item;
  final ValueChanged<int> onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: .start,
      spacing: 6,
      children: [
        Text(
          item.product.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
        ),
        Text(
          '\$${item.product.price.toStringAsFixed(2)}',
          style: theme.textTheme.titleSmall?.copyWith(
            color: MifakColors.priceColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            CartItemQuantityControl(
              quantity: item.quantity,
              onChanged: onQuantityChanged,
            ),
            Text(
              '\$${item.totalPrice.toStringAsFixed(2)}',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
