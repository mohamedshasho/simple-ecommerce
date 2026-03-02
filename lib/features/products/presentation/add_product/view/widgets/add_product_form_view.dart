import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/extensions/context_extensions.dart';
import '../../../../../../core/widgets/custom_text_field.dart';
import '../../cubit/add_product_cubit.dart';

class AddProductFormView extends StatefulWidget {
  const AddProductFormView({super.key});

  @override
  State<AddProductFormView> createState() => _AddProductFormViewState();
}

class _AddProductFormViewState extends State<AddProductFormView> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _categoryController = TextEditingController();
  final _imageController = TextEditingController();

  String get _title => _titleController.text.trim();

  String get _description => _descriptionController.text.trim();

  String get _category => _categoryController.text.trim();

  String get _imageUrl => _imageController.text.trim();

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final price = double.tryParse(_priceController.text.trim());
    if (price == null) {
      return;
    }

    context.read<AddProductCubit>().submit(
      title: _title,
      price: price,
      description: _description,
      category: _category,
      image: _imageUrl,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: 12,
        children: [
          _ImagePreview(controller: _imageController),
          const SizedBox(height: 4),

          CustomTextField(
            controller: _titleController,
            label: tr.add_product_label_title,
            hint: tr.add_product_hint_title,
            textInputAction: TextInputAction.next,
            validator: (v) => (v == null || v.isEmpty) ? tr.error_required_field : null,
          ),

          CustomTextField(
            controller: _priceController,
            label: tr.add_product_label_price,
            hint: tr.add_product_hint_price,
            inputType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
            validator: (v) {
              if (v == null || v.isEmpty) {
                return tr.error_required_field;
              }
              if (double.tryParse(v) == null) {
                return tr.error_invalid_number;
              }
              return null;
            },
          ),

          CustomTextField(
            controller: _categoryController,
            label: tr.add_product_label_category,
            hint: tr.add_product_hint_category,
            textInputAction: TextInputAction.next,
            scrollPadding: const EdgeInsets.only(bottom: 100),
            validator: (v) => (v == null || v.isEmpty) ? tr.error_required_field : null,
          ),

          CustomTextField(
            controller: _descriptionController,
            label: tr.add_product_label_description,
            hint: tr.add_product_hint_description,
            maxLines: 4,
            scrollPadding: const EdgeInsets.only(bottom: 150),
            textInputAction: TextInputAction.next,
            validator: (v) => (v == null || v.isEmpty) ? tr.error_required_field : null,
          ),

          CustomTextField(
            controller: _imageController,
            label: tr.add_product_label_image,
            hint: tr.add_product_hint_image,
            textInputAction: TextInputAction.done,
            inputType: TextInputType.url,
            scrollPadding: const EdgeInsets.only(bottom: 100),
            validator: (v) => (v == null || v.isEmpty) ? tr.error_required_field : null,
          ),

          Builder(
            builder: (context) {
              final isLoading = context.select(
                (AddProductCubit cubit) => cubit.state.status.isLoading,
              );
              return ElevatedButton(
                onPressed: isLoading ? null : _onSubmit,
                child: isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(tr.add_product_submit),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ImagePreview extends StatelessWidget {
  const _ImagePreview({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr;

    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, value, _) => Container(
        height: context.screenHeight * 0.2,
        width: double.infinity,
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.colorScheme.outline.withValues(alpha: .3)),
        ),
        child: value.text.isEmpty
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.image_outlined,
                    size: 48,
                    color: theme.colorScheme.onSurfaceVariant.withValues(alpha: .5),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tr.add_product_image_preview,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: value.text,
                  fit: BoxFit.contain,
                  errorWidget: (_, _, _) => Column(
                    mainAxisAlignment: .center,
                    spacing: 4,
                    children: [
                      Icon(
                        Icons.broken_image_outlined,
                        size: 48,
                        color: theme.colorScheme.error,
                      ),

                      Text(
                        tr.add_product_error_invalid_image,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
