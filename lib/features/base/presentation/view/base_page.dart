import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/base_cubit.dart';
import 'widgets/base_bottom_navigation_view.dart';

class BasePage extends StatelessWidget {
  const BasePage({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<BaseCubit, BaseState>(
      listenWhen: (prev, next) => prev.tab != next.tab,
      listener: (context, state) => context.goNamed(state.tab.route.name),
      child: Scaffold(
        bottomNavigationBar: const BaseBottomNavigationView(),
        body: child,
      ),
    );
  }
}
