import 'package:flutter/material.dart';

class ProductFailureView extends StatelessWidget {
  const ProductFailureView({required this.errorMessage, super.key});

  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          const Icon(Icons.error_outline, size: 48),
          Text(errorMessage ?? ''),
        ],
      ),
    );
  }
}