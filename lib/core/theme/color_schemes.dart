import 'package:flutter/material.dart';

final class MifakColors {
  // Brand
  static const Color primary = Color(0xFF1A237E); // Deep Indigo
  static const Color secondary = Color(0xFFFF6F00); // Amber accent

  // E-Commerce specific
  static const Color priceColor = Color(0xFF2E7D32); // Green for prices
  static const Color saleColor = Color(0xFFD32F2F); // Red for sale/discount
  static const Color cartBadge = Color(0xFFFF6F00); // Badge on cart icon
  static const Color ratingColor = Color(0xFFFFC107); // Star rating yellow

  // Neutrals
  static const Color background = Color(0xFFF5F5F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1C1B1F);
  static const Color textSecondary = Color(0xFF49454F);
  static const Color border = Color(0xFFCAC4D0);

  // Status
  static const Color pending = Color(0xFFF59E0B);
  static const Color confirmed = Color(0xFF2563EB);
  static const Color inProgress = Color(0xFF7C3AED);
  static const Color completed = Color(0xFF16A34A);
  static const Color cancelled = Color(0xFFDC2626);
}



const ColorScheme lightColorScheme = ColorScheme(
  brightness: Brightness.light,

  primary: MifakColors.primary,
  onPrimary: Colors.white,

  secondary: MifakColors.secondary,
  onSecondary: Colors.white,

  tertiary: MifakColors.confirmed,
  onTertiary: Colors.white,

  error: MifakColors.cancelled,
  onError: Colors.white,

  surface: MifakColors.surface,
  surfaceContainer: MifakColors.background,
  onSurface: MifakColors.textPrimary,

  outline: MifakColors.border,
  shadow: Color(0xFF6C6C6C),

  // === Primary colors (buttons, active states, FAB, links)
  primaryContainer: Color(0xFF0A678F),
  onPrimaryContainer: Color(0xFFE0F4FF),

  // === Secondary colors (accents, chips, highlights)
  secondaryContainer: Color(0xFF007A6B),
  onSecondaryContainer: Color(0xFFB8FFF2),

  // === Tertiary (subtle attention / input highlights)
  tertiaryContainer: Color(0xFF6B6B6B),
  onTertiaryContainer: Color(0xFFEFEFEF),

  // === Error
  errorContainer: Color(0xFF8C0009),
  onErrorContainer: Color(0xFFFDECEC),

  // === Surfaces & backgrounds


  surfaceVariant: Color(0xFF2A2A2A),
  onSurfaceVariant: Color(0xFFBFC3C6),

  // === Background / scaffold

  // === Outline / borders
  outlineVariant: Color(0xFF6C6C6C),

  // === Inverse elements (for toast / snackbar)
  inverseSurface: Color(0xFFF4F6F8),
  onInverseSurface: Color(0xFF004E7C),

  // === Misc
  surfaceTint: Color(0xFF004E7C),
  scrim: Color(0xFF000000),
);

/// Use same scheme for both light & dark for MVP (dark first).
const ColorScheme darkColorScheme = lightColorScheme;
