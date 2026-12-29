import 'package:material_ui/material_ui.dart';
import 'package:conta_carbo/l10n/generated/app_localizations.dart';

import '../theme/app_typography.dart';

extension BuildContextX on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this)!;
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get appColors => theme.colorScheme;
  AppTypography get appTypography => AppTypography.of(this);
  TextScaler get textScaler => MediaQuery.textScalerOf(this);
  bool get isLargeText => textScaler.scale(16) / 16 >= 1.3;
  bool get isDarkMode => theme.brightness == Brightness.dark;
}
