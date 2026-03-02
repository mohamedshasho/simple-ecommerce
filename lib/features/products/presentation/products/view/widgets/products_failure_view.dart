import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/extensions/context_extensions.dart';
import '../../cubit/products_cubit.dart';

class ProductsFailureView extends StatelessWidget {
  const ProductsFailureView({super.key, this.errorMessage});

  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.grey),
          const SizedBox(height: 12),
          Text(
            errorMessage ?? context.tr.error_no_internet,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => context.read<ProductsCubit>().fetchData(),
            icon: const Icon(Icons.refresh),
            label: Text(context.tr.home_retry),
          ),
        ],
      ),
    );
  }
}
