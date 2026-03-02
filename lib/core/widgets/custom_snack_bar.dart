import 'package:flutter/material.dart';

enum CustomSnackBarType {
  success(Icons.check_circle_rounded),
  warning(Icons.warning),
  error(Icons.error)
  ;

  const CustomSnackBarType(this.icon);

  final IconData icon;
}

extension CustomSnackBarTypeX on CustomSnackBarType {
  Color backgroundColor(ColorScheme s) => switch (this) {
    CustomSnackBarType.success => s.tertiary,
    CustomSnackBarType.warning => s.secondaryFixed,
    CustomSnackBarType.error => s.error,
  };

  Color foregroundColor(ColorScheme s) => switch (this) {
    CustomSnackBarType.success => s.onTertiary,
    CustomSnackBarType.warning => s.onSecondary,
    CustomSnackBarType.error => s.onError,
  };
}

abstract class CustomSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    CustomSnackBarType type = CustomSnackBarType.success,
    Duration duration = const Duration(seconds: 3),
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final snackBar = SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: type.backgroundColor(colorScheme),
      elevation: 2,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      duration: duration,
      showCloseIcon: true,
      content: Row(
        spacing: 12,
        children: [
          Icon(type.icon, color: type.foregroundColor(colorScheme)),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: type.foregroundColor(colorScheme),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );

    final messenger = ScaffoldMessenger.maybeOf(context);

    if (messenger == null) {
      return;
    }
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}
