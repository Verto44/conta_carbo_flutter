import 'package:material_ui/material_ui.dart';

import '../../features/auth/presentation/create_account/di/create_account_di.dart';
import '../../features/auth/presentation/login/di/login_di.dart';
import '../../features/auth/presentation/password_recovery/di/reset_password_di.dart';
import '../../features/home/presentation/di/home_di.dart';
import '../../features/root/presentation/di/root_di.dart';
import 'app_page.dart';
import 'app_routes.dart';
import 'page_dependency.dart';

class AppRouteManager {
  AppRouteManager._() {
    addPage(AppPage(route: AppRoutes.root, createDependency: RootDI.new));
    addPage(AppPage(route: AppRoutes.login, createDependency: LoginDI.new));
    addPage(AppPage(route: AppRoutes.createAccount, createDependency: CreateAccountDI.new));
    addPage(AppPage(route: AppRoutes.resetPassword, createDependency: ResetPasswordDI.new));
    addPage(AppPage(route: AppRoutes.home, createDependency: HomeDI.new));
  }

  static final AppRouteManager instance = AppRouteManager._();
  final Map<String, WidgetBuilder> _appPages = {};

  Map<String, WidgetBuilder> getPages() => _appPages;

  void addPage(AppPage appPage) {
    _appPages[appPage.route] = (_) => _PageDependencyScope(createDependency: appPage.createDependency);
  }
}

class _PageDependencyScope extends StatefulWidget {
  const _PageDependencyScope({required this.createDependency});

  final PageDependency Function() createDependency;

  @override
  State<_PageDependencyScope> createState() => _PageDependencyScopeState();
}

class _PageDependencyScopeState extends State<_PageDependencyScope> {
  PageDependency? _pageDependency;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _pageDependency ??= widget.createDependency()
      ..routeArguments = ModalRoute.of(context)?.settings.arguments
      ..init();
  }

  @override
  Widget build(BuildContext context) => _pageDependency!.getPage();
}
