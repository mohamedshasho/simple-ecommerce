import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/widgets/custom_snack_bar.dart';
import '../cubit/add_product_cubit.dart';
import 'widgets/add_product_form_view.dart';

class AddProductPage extends StatelessWidget {
  const AddProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr;

    return BlocListener<AddProductCubit, AddProductState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == AddProductStatus.success) {
          CustomSnackBar.show(context, message: tr.add_product_success);
          context.pop(true);
        } else if (state.status == AddProductStatus.error) {
          CustomSnackBar.show(
            context,
            message: state.errorMessage ?? tr.error_generic,
            type: CustomSnackBarType.error,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            tr.add_product,
            style: theme.textTheme.headlineMedium,
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsetsDirectional.only(
            start: 20,
            end: 20,
            top: 20,
            bottom: context.bottomPadding + 20,
          ),
          physics: const ClampingScrollPhysics(),
          child: const AddProductFormView(),
        ),
      ),
    );
  }
}
