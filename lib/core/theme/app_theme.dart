import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:conta_carbo/gen/fonts.gen.dart';

import 'app_colors.dart';
import 'app_typography.dart';
import 'app_radius.dart';
import 'app_spacing.dart';

abstract final class AppTheme {
  static final light = _build(Brightness.light);
  static final dark = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final background = isDark ? AppColors.darkBackground : AppColors.paper;
    final colors =
        ColorScheme.fromSeed(
          seedColor: AppColors.green,
          brightness: brightness,
        ).copyWith(
          primary: isDark ? AppColors.darkPrimary : AppColors.green,
          onPrimary: isDark ? AppColors.darkBackground : Colors.white,
          secondary: isDark ? AppColors.darkPrimary : AppColors.forest,
          surface: isDark ? AppColors.darkSurface : Colors.white,
          onSurface: isDark ? AppColors.darkText : AppColors.forest,
          onSurfaceVariant: isDark ? AppColors.darkMuted : AppColors.muted,
          outline: isDark ? AppColors.darkLine : AppColors.line,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: FontFamily.inter,
      scaffoldBackgroundColor: background,
      colorScheme: colors,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        contentPadding: const EdgeInsets.all(AppSpacing.space16),
        hintStyle: AppTypography.bodyMedium.copyWith(
          color: colors.onSurfaceVariant,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.radius12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.radius12),
          borderSide: BorderSide(color: colors.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.radius12),
          borderSide: BorderSide(color: colors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.radius12),
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.radius12),
          borderSide: BorderSide(color: colors.error, width: 2),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.forest,
        foregroundColor: Colors.white,
        toolbarHeight: 72,
        titleTextStyle: AppTypography.appBarTitle,
        systemOverlayStyle: SystemUiOverlayStyle.light.copyWith(
          systemNavigationBarColor: background,
          systemNavigationBarIconBrightness: isDark
              ? Brightness.light
              : Brightness.dark,
        ),
      ),
      textTheme: AppTypography.textTheme.apply(
        bodyColor: colors.onSurface,
        displayColor: colors.onSurface,
      ),
    );
  }
}
