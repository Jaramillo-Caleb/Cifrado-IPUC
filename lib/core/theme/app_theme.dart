import 'package:flutter/material.dart';

/// Tokens visuales oficiales de Cifrado-IPUC (MVP - Tema Claro).
/// El Tema Oscuro de Escenario se integrará en Fase 2 (HU-14).
abstract final class AppColors {
  static const Color background = Color(0xFFFAF8F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF0EFEA);
  static const Color border = Color(0xFFE5E2DA);

  static const Color primaryDark = Color(0xFF141414);
  static const Color textPrimary = Color(0xFF181818);
  static const Color textSecondary = Color(0xFF6B6B6B);

  // Color de acordes y acciones primarias de edición ("Guardar", "Ranura 2")
  static const Color chordAmber = Color(0xFF9A5B13);
  static const Color instrumentalBg = Color(0xFFFDF8E8);
  static const Color instrumentalBorder = Color(0xFFEFE2B8);

  // Teclado musical oscuro (Editor Modo Acordes)
  static const Color keyboardBg = Color(0xFF141414);
  static const Color keySurface = Color(0xFF262626);
  static const Color keyAccent = Color(0xFFB45309);
  static const Color keyHighlightText = Color(0xFFFBBF24);

  // Acciones destructivas ("Eliminar", "Borrar")
  static const Color danger = Color(0xFFB91C1C);
}

abstract final class AppTheme {
  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryDark,
        onPrimary: Colors.white,
        secondary: AppColors.chordAmber,
        onSecondary: Colors.white,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
        error: AppColors.danger,
        onError: Colors.white,
        outline: AppColors.border,
      ),
    );

    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: (base.textTheme.titleLarge ?? const TextStyle())
            .copyWith(
              fontFamily: 'Roboto',
              color: AppColors.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: Colors.transparent,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
          );
        }),
      ),
    );
  }
}
