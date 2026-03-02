import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/product_details_cubit.dart';
import 'widgets/add_to_cart_bar.dart';
import 'widgets/product_failure_view.dart';
import 'widgets/product_image_sliver.dart';
import 'widgets/product_info_section.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
        buildWhen: (previous, current) => previous.status != current.status,
        builder: (context, state) => switch (state.status) {
          ProductDetailsStatus.loading => const Center(child: CircularProgressIndicator()),
          ProductDetailsStatus.error => ProductFailureView(errorMessage: state.errorMessage),
          ProductDetailsStatus.loaded => CustomScrollView(
            slivers: [
              ProductImageSliver(product: state.product!),
              SliverToBoxAdapter(
                child: ProductInfoSection(product: state.product!),
              ),
            ],
          ),
          _ => const SizedBox.shrink(),
        },
      ),
      bottomNavigationBar: const AddToCartBar(),
    );
  }
}
