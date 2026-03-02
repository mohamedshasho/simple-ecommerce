import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../domain/entities/product_entity.dart';

class ProductImageSliver extends StatelessWidget {
  const ProductImageSliver({super.key, required this.product});

  final ProductEntity product;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          color: Colors.white,
          padding: const EdgeInsets.all(32),
          child: Hero(
            tag: 'product_${product.id}',
            child: CachedNetworkImage(
              imageUrl: product.image,
              fit: BoxFit.contain,
              errorWidget: (_, _, _) => const Icon(
                Icons.image_not_supported_outlined,
                size: 80,
                color: Colors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
