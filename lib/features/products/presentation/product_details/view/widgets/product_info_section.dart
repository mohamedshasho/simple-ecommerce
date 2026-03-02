import 'package:flutter/material.dart';

import '../../../../../../core/extensions/context_extensions.dart';
import '../../../../../../core/theme/color_schemes.dart';
import '../../../../domain/entities/product_entity.dart';
import 'product_quantity_selector.dart';

class ProductInfoSection extends StatelessWidget {
  const ProductInfoSection({super.key, required this.product});

  final ProductEntity product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CategoryChip(
            category: product.category,
          ),
          const SizedBox(height: 12),
          Text(
            product.title,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _PriceAndRatingRow(product: product),
          const SizedBox(height: 20),
          Text(tr.product_description, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Text(
            product.description ?? '',
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                tr.product_quantity,
                style: theme.textTheme.titleSmall,
              ),
              const ProductQuantitySelector(),
            ],
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Chip(
      label: Text(
        category[0].toUpperCase() + category.substring(1),
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onPrimary,
        ),
      ),
      backgroundColor: theme.colorScheme.primary,
      side: BorderSide.none,
    );
  }
}

class _PriceAndRatingRow extends StatelessWidget {
  const _PriceAndRatingRow({required this.product});

  final ProductEntity product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Text(
          '\$${product.price.toStringAsFixed(2)}',
          style: theme.textTheme.headlineMedium?.copyWith(
            color: MifakColors.priceColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        _RatingBadge(rate: product.ratingRate, count: product.ratingCount),
      ],
    );
  }
}

class _RatingBadge extends StatelessWidget {
  const _RatingBadge({required this.rate, required this.count});

  final double rate;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: MifakColors.ratingColor.withValues(alpha: .15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        spacing: 4,
        children: [
          const Icon(Icons.star_rounded, size: 18, color: MifakColors.ratingColor),

          Text(
            '$rate ($count)',
            style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
