import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/router/routes.dart';
import '../cubit/products_cubit.dart';
import 'widgets/category_chip_list.dart';
import 'widgets/products_failure_view.dart';
import 'widgets/products_view.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  Future<void> _onAddProduct(BuildContext context) async {
    final isAdded = await context.pushNamed<bool?>(Routes.addProduct.name);

    if (!context.mounted) {
      return;
    }

    if (isAdded ?? false) {
      context.read<ProductsCubit>().fetchData();
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          tr.home_discover,
          style: theme.textTheme.headlineMedium,
        ),
        actions: [
          IconButton(
            onPressed: () => _onAddProduct(context),
            icon: const Icon(Icons.add_circle_outline),
            tooltip: tr.add_product,
          ),
        ],
      ),
      body: BlocBuilder<ProductsCubit, ProductsState>(
        buildWhen: (previous, current) => previous.status != current.status,
        builder: (context, state) => switch (state.status) {
          ProductsStatus.loading => const Center(child: CircularProgressIndicator()),
          ProductsStatus.failure => const ProductsFailureView(),
          ProductsStatus.loaded => Column(
            crossAxisAlignment: .start,
            spacing: 4,
            children: [
              const SizedBox(height: 2),
              const CategoryChipList(),
              ProductsView(state.products),
            ],
          ),
          _ => const SizedBox(),
        },
      ),
    );
  }
}
