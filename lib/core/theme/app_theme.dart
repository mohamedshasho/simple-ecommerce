import 'package:flutter/material.dart';

import 'color_schemes.dart';

ThemeData get lightThemeData {
  return ThemeData(

    fontFamily: 'Quicksand',
    useMaterial3: true,
    colorScheme: lightColorScheme,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: <TargetPlatform, PageTransitionsBuilder>{
        TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
    scaffoldBackgroundColor: lightColorScheme.surfaceContainer,
    textTheme: TextTheme(
      headlineLarge: const TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: MifakColors.textPrimary,
      ),
      headlineMedium: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: MifakColors.textPrimary,
      ),
      titleMedium: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: MifakColors.textPrimary,
      ),
      bodyLarge: const TextStyle(
        fontSize: 16,
        color: MifakColors.textPrimary,
      ),
      bodyMedium: const TextStyle(
        fontSize: 14,
        color: MifakColors.textSecondary,
      ),
      displaySmall: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        color: lightColorScheme.onSurface,
      ),
      headlineSmall: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: lightColorScheme.onSurface,
      ),
      // Log in
      titleLarge: TextStyle(fontSize: 18, color: lightColorScheme.onSurface),
      // screen title "All Products"
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: lightColorScheme.onSurface,
      ),
      bodySmall: TextStyle(fontSize: 12, color: lightColorScheme.onSurface),
      labelLarge: TextStyle(fontSize: 14, color: lightColorScheme.onSurface),
      labelMedium: TextStyle(fontSize: 11, color: lightColorScheme.onSurface),
      labelSmall: TextStyle(
        fontSize: 10,
        color: lightColorScheme.onSecondary,
        fontWeight: FontWeight.w400,
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: lightColorScheme.primary),
    dividerTheme: DividerThemeData(color: lightColorScheme.primaryFixed),
    hintColor: lightColorScheme.onSurfaceVariant,
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: lightColorScheme.primary.withValues(alpha: .5),
      cursorColor: lightColorScheme.primary,
      selectionHandleColor: lightColorScheme.primary,
    ),
    inputDecorationTheme: InputDecorationTheme(
      errorStyle: TextStyle(color: lightColorScheme.error),
      floatingLabelStyle: TextStyle(color: lightColorScheme.primary, fontSize: 14),
      labelStyle: TextStyle(color: lightColorScheme.onSurfaceVariant, fontSize: 18),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 13,
        color: lightColorScheme.onSurfaceVariant,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: lightColorScheme.outline, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: lightColorScheme.outline, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: lightColorScheme.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: lightColorScheme.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: lightColorScheme.error, width: 2),
      ),
      fillColor: lightColorScheme.surface,
      filled: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith<Color>(
          (states) => states.contains(WidgetState.disabled)
              ? lightColorScheme.primary.withValues(alpha: .5)
              : lightColorScheme.primary,
        ),
        foregroundColor: WidgetStateProperty.all(lightColorScheme.onPrimary),
        textStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Quicksand'),
        ),
        padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 12, horizontal: 20)),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        elevation: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.pressed) ? 4.0 : 2.0,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(lightColorScheme.primary),
        foregroundColor: WidgetStatePropertyAll(lightColorScheme.onPrimary),
        elevation: const WidgetStatePropertyAll(2),
        textStyle: const WidgetStatePropertyAll(
          TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStateProperty.all(
          TextStyle(fontSize: 12, color: lightColorScheme.onPrimary, fontFamily: 'Quicksand'),
        ),
        backgroundColor: WidgetStateProperty.all(lightColorScheme.primary),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: lightColorScheme.surface,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: lightColorScheme.onSurface,
      ),
      iconTheme: IconThemeData(color: lightColorScheme.primary),
      centerTitle: true,
    ),

    cardTheme: CardThemeData(
      color: MifakColors.surface,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    chipTheme: ChipThemeData(
      backgroundColor: lightColorScheme.surfaceContainer,
      selectedColor: lightColorScheme.primary,
      labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
      secondaryLabelStyle: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: lightColorScheme.onPrimary,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      side: BorderSide(color: lightColorScheme.outline.withValues(alpha: .3)),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    ),

    badgeTheme: const BadgeThemeData(
      backgroundColor: MifakColors.cartBadge,
      textColor: Colors.white,
      textStyle: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: lightColorScheme.primary,
      foregroundColor: lightColorScheme.onPrimary,
      extendedIconLabelSpacing: 6,
      extendedSizeConstraints: const BoxConstraints(maxHeight: 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      extendedPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      extendedTextStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: lightColorScheme.surface,
      actionsPadding: EdgeInsets.zero,
      contentTextStyle: TextStyle(fontSize: 13, color: lightColorScheme.onSurfaceVariant),
      titleTextStyle: TextStyle(
        fontSize: 14,
        color: lightColorScheme.onSurfaceVariant,
        fontWeight: FontWeight.bold,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadiusDirectional.all(Radius.circular(10)),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: lightColorScheme.surface,
      selectedItemColor: lightColorScheme.primary,
      unselectedItemColor: lightColorScheme.onSurfaceVariant,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w400),
    ),
    dialogBackgroundColor: lightColorScheme.surface,
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: MifakColors.primary,
        side: const BorderSide(color: MifakColors.primary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        backgroundColor: lightColorScheme.surface,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        visualDensity: VisualDensity.compact,
      ),
    ),
    iconTheme: IconThemeData(color: lightColorScheme.primary),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: lightColorScheme.error,
      elevation: 1,
      closeIconColor: lightColorScheme.onError,
      insetPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    datePickerTheme: DatePickerThemeData(
      backgroundColor: lightColorScheme.surface,
      surfaceTintColor: lightColorScheme.surfaceTint,
      elevation: 2,
      cancelButtonStyle: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(lightColorScheme.errorContainer),
        foregroundColor: WidgetStatePropertyAll(lightColorScheme.onError),
      ),
      confirmButtonStyle: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(lightColorScheme.primary),
        foregroundColor: WidgetStatePropertyAll(lightColorScheme.onPrimary),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: lightColorScheme.outline),
      ),

      // Header
      headerBackgroundColor: lightColorScheme.primary,
      headerForegroundColor: lightColorScheme.onPrimary,
      headerHeadlineStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
      headerHelpStyle: TextStyle(
        color: lightColorScheme.onPrimary.withOpacity(0.9),
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),

      // Weekday & day cells
      weekdayStyle: TextStyle(
        color: lightColorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w600,
        fontSize: 12,
      ),
      dayStyle: const TextStyle(fontWeight: FontWeight.w600),
      dayForegroundColor: MaterialStateColor.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return lightColorScheme.onSurfaceVariant;
        }
        if (states.contains(MaterialState.selected)) {
          return lightColorScheme.onPrimary;
        }
        return lightColorScheme.onSurface;
      }),
      dayBackgroundColor: MaterialStateColor.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return lightColorScheme.primary;
        }
        if (states.contains(MaterialState.disabled)) {
          return lightColorScheme.surfaceContainerHigh;
        }
        return Colors.transparent;
      }),

      // "Today" highlight
      todayForegroundColor: MaterialStatePropertyAll(lightColorScheme.onTertiaryContainer),
      todayBackgroundColor: MaterialStatePropertyAll(lightColorScheme.tertiaryContainer),

      // Year grid (year selector)
      yearForegroundColor: MaterialStateColor.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return lightColorScheme.onPrimary;
        }
        if (states.contains(MaterialState.disabled)) {
          return lightColorScheme.onSurfaceVariant;
        }
        return lightColorScheme.onSurface;
      }),
      yearBackgroundColor: MaterialStateColor.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return lightColorScheme.primary;
        }
        return Colors.transparent;
      }),
    ),
    expansionTileTheme: ExpansionTileThemeData(
      backgroundColor: lightColorScheme.primaryFixedDim,
      collapsedBackgroundColor: lightColorScheme.primaryFixedDim,
      textColor: lightColorScheme.onPrimary,
      collapsedTextColor: lightColorScheme.onPrimary,
      childrenPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

      collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: lightColorScheme.primary,
      tileColor: lightColorScheme.surface,
      textColor: lightColorScheme.onSurface,
      titleTextStyle: TextStyle(
        fontSize: 14,
        color: lightColorScheme.onSurface,
        fontWeight: FontWeight.w500,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
    ),
  );
}

///Dark Mode Theme
ThemeData get darkThemeData {
  return lightThemeData;
}
