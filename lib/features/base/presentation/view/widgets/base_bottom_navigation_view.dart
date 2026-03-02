import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../cart/data/models/cart_model.dart';
import '../../../../cart/presentation/bloc/cart_bloc.dart';
import '../../cubit/base_cubit.dart';
import '../../enum/bottom_bar_item.dart';

class BaseBottomNavigationView extends StatelessWidget {
  const BaseBottomNavigationView({super.key});

  void _onSelectedTab(BuildContext context, BottomBarItem tab) {
    context.read<BaseCubit>().onTabChanged(tab);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final selectedTab = context.select<BaseCubit, BottomBarItem>(
      (cubit) => cubit.state.tab,
    );

    return BottomNavigationBar(
      currentIndex: BottomBarItem.values.indexOf(selectedTab),
      backgroundColor: colorScheme.surface,
      selectedItemColor: colorScheme.primary,
      unselectedItemColor: colorScheme.onSurfaceVariant,
      onTap: (index) => _onSelectedTab(context, BottomBarItem.values[index]),
      items: BottomBarItem.values.map((tab) {
        final isCart = tab == BottomBarItem.cart;
        final icon = isCart
            ? Builder(
                builder: (context) {
                  final cartCount = context.select(
                    (CartBloc bloc) => bloc.state.cart.totalItems,
                  );
                  return Badge(
                    isLabelVisible: cartCount > 0,
                    label: Text('$cartCount'),
                    child: Icon(tab.icon),
                  );
                },
              )
            : Icon(tab.icon);
        return BottomNavigationBarItem(
          icon: icon,
          label: tab.label(context),
          tooltip: tab.route.name,
        );
      }).toList(),
    );
  }
}
