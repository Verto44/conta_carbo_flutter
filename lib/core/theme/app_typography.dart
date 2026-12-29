import 'package:material_ui/material_ui.dart';
import 'package:conta_carbo/gen/fonts.gen.dart';

class AppTypography {
  const AppTypography._(this._theme);

  final ThemeData _theme;

  static AppTypography of(BuildContext context) =>
      AppTypography._(Theme.of(context));

  static const displayLarge = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 57,
    fontWeight: FontWeight.w400,
  );
  static const displayMedium = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 45,
    fontWeight: FontWeight.w400,
  );
  static const displaySmall = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 36,
    fontWeight: FontWeight.bold,
  );
  static const headlineLarge = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 32,
    fontWeight: FontWeight.w400,
  );
  static const headlineMedium = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );
  static const headlineSmall = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );
  static const titleLarge = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );
  static const titleMedium = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  static const titleSmall = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  static const bodyLarge = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 18,
    fontWeight: FontWeight.w400,
  );
  static const bodyMedium = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 17,
    fontWeight: FontWeight.w400,
  );
  static const bodySmall = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 15,
    fontWeight: FontWeight.w400,
  );
  static const labelLarge = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 17,
    fontWeight: FontWeight.w600,
  );
  static const labelMedium = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );
  static const labelSmall = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );

  static final appBarTitle = titleMedium.copyWith(
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  static final appBarSubtitle = labelSmall.copyWith(color: Colors.white);
  TextStyle get bodyMuted => _theme.textTheme.bodyMedium!.copyWith(
    color: _theme.colorScheme.onSurfaceVariant,
  );
  TextStyle get bodyStrong =>
      _theme.textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold);
  TextStyle get action =>
      _theme.textTheme.labelSmall!.copyWith(color: _theme.colorScheme.primary);

  TextStyle get actionMuted => _theme.textTheme.labelSmall!.copyWith(
    color: _theme.colorScheme.onSurfaceVariant,
  );

  static const textTheme = TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    displaySmall: displaySmall,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  );
}
