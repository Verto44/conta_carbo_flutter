import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'core/di/di_locator.dart';
import 'core/di/setup_app_dependencies.dart';
import 'l10n/generated/app_localizations.dart';
import 'core/routes/app_route_manager.dart';
import 'core/routes/app_routes.dart';

void main() {
  setupAppDependencies(DiLocator.container);
  runApp(const ContaCarboApp());
}

class ContaCarboApp extends StatelessWidget {
  const ContaCarboApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    onGenerateTitle: (context) => AppLocalizations.of(context)!.app_name,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    themeMode: ThemeMode.system,
    initialRoute: AppRoutes.root,
    routes: AppRouteManager.instance.getPages(),
  );
}
