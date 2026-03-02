import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/base/base.dart';
import '../../features/cart/presentation/bloc/cart_bloc.dart';
import '../../features/cart/presentation/view/cart_page.dart';
import '../../features/products/presentation/add_product/cubit/add_product_cubit.dart';
import '../../features/products/presentation/add_product/view/add_product_page.dart';
import '../../features/products/presentation/product_details/cubit/product_details_cubit.dart';
import '../../features/products/presentation/product_details/view/product_details_page.dart';
import '../../features/products/presentation/products/cubit/products_cubit.dart';
import '../../features/products/presentation/products/view/products_page.dart';
import '../di/init_dependencies.dart';
import 'routes.dart';

abstract class AppRouter {
  static final _rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');

  static final GoRouter router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/products',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, child) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => getIt<BaseCubit>()),
            BlocProvider(create: (context) => getIt<CartBloc>()..add(const Load())),
          ],
          child: BasePage(child: child),
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/products',
                name: Routes.products.name,
                pageBuilder: (_, state) => _fade(
                  state,
                  BlocProvider(
                    create: (context) => getIt<ProductsCubit>()..fetchData(),
                    child: const ProductsPage(),
                  ),
                ),
                routes: [
                  GoRoute(
                    path: '/add-product',
                    parentNavigatorKey: _rootKey,
                    name: Routes.addProduct.name,
                    pageBuilder: (_, state) => _fade(
                      state,
                      BlocProvider(
                        create: (context) => getIt<AddProductCubit>(),
                        child: const AddProductPage(),
                      ),
                    ),
                  ),
                  GoRoute(
                    path: '/:id',
                    name: Routes.productDetails.name,
                    pageBuilder: (_, state) {
                      final id = int.parse(state.pathParameters['id']!);
                      return _fade(
                        state,
                        BlocProvider(
                          create: (context) => getIt<ProductDetailsCubit>()..loadProduct(id),
                          child: const ProductDetailsPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/cart',
                name: Routes.cart.name,
                pageBuilder: (_, state) => _fade(
                  state,
                  const CartPage(),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
    debugLogDiagnostics: true,
  );
}

CustomTransitionPage<void> _fade(GoRouterState state, Widget child) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, anim, secAnim, child) =>
        FadeTransition(opacity: anim, child: child),
  );
}
