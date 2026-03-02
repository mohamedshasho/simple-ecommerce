import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/cart_model.dart';
import '../bloc/cart_bloc.dart';
import 'widgets/cart_empty_view.dart';
import 'widgets/cart_list_view.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocBuilder<CartBloc, CartState>(
          buildWhen: (previous, current) => previous.status != current.status,
          builder: (context, state) => switch (state.status) {
            CartStatus.loading => const Center(child: CircularProgressIndicator()),
            CartStatus.failure => Center(child: Text(state.error ?? 'An error occurred')),
            CartStatus.loaded =>
              state.cart.isEmpty ? const CartEmptyView() : CartListView(state.cart),
            _ => const SizedBox(),
          },
        ),
      ),
    );
  }
}
