import 'package:material_ui/material_ui.dart';

import '../../features/auth/presentation/login/di/login_di.dart';
import '../../features/auth/presentation/create_account/di/create_account_di.dart';
import '../../features/auth/presentation/password_recovery/di/reset_password_di.dart';
import '../../features/home/presentation/di/home_di.dart';
import 'app_routes.dart';

abstract final class AppRouteManager {
  static Map<String, WidgetBuilder> getPages() => {
    AppRoutes.login: (_) => LoginDI().getPage(),
    AppRoutes.createAccount: (_) => CreateAccountDI().getPage(),
    AppRoutes.resetPassword: (context) {
      final argument = ModalRoute.of(context)?.settings.arguments;
      return ResetPasswordDI().getPage(
        email: argument is String ? argument : '',
      );
    },
    AppRoutes.home: (_) => HomeDI().getPage(),
  };
}
