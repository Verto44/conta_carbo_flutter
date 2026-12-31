import '../../../../../core/di/di_locator.dart';
import '../../../../../core/routes/page_dependency.dart';
import '../../../domain/repositories/i_auth_repository.dart';
import '../controllers/login_controller.dart';
import '../ui/pages/login_page.dart';

class LoginDI extends PageDependency {
  late final String _instanceName;

  @override
  void init() {
    _instanceName = getInstanceName();
    final locator = DiLocator.container;
    locator.registerSingleton<LoginController>(
      LoginController(repository: locator.get<IAuthRepository>(), instanceName: _instanceName),
      instanceName: _instanceName,
    );
  }

  @override
  LoginPage getPage() => LoginPage(controller: DiLocator.container.get<LoginController>(instanceName: _instanceName));
}
