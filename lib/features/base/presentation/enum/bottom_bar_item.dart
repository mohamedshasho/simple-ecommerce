import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/routes.dart';

enum BottomBarItem {
  home(icon: Icons.home, route: Routes.products),
  cart(icon: Icons.shopping_cart, route: Routes.cart);

  const BottomBarItem({
    required this.icon,
    required this.route,
  });

  final IconData icon;
  final Routes route;
}

extension BottomBarItemExtension on BottomBarItem {
  String label(BuildContext context) => switch (this) {
    BottomBarItem.home => context.tr.home,
    BottomBarItem.cart => context.tr.cart,
  };
}
