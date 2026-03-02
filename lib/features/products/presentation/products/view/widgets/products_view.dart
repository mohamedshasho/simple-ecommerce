import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/router/routes.dart';
import '../../../../domain/entities/product_item_entity.dart';
import 'product_card.dart';

class ProductsView extends StatelessWidget {
  const ProductsView(this.products, {super.key});

  final List<ProductItemEntity> products;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(
            product: product,
            onTap: () => context.pushNamed(
              Routes.productDetails.name,
              pathParameters: {'id': product.id.toString()},
            ),
          );
        },
      ),
    );
  }
}
