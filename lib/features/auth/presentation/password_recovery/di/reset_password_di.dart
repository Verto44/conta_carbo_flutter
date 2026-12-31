import '../../../../../core/di/di_locator.dart';
import '../../../../../core/routes/page_dependency.dart';
import '../../../domain/repositories/i_auth_repository.dart';
import '../controllers/reset_password_controller.dart';
import '../ui/pages/reset_password_page.dart';

class ResetPasswordDI extends PageDependency {
  late final String _instanceName;

  @override
  void init() {
    _instanceName = getInstanceName();
    final locator = DiLocator.container;
    locator.registerSingleton<ResetPasswordController>(
      ResetPasswordController(
        repository: locator.get<IAuthRepository>(),
        instanceName: _instanceName,
        email: routeArguments is String ? routeArguments as String : '',
      ),
      instanceName: _instanceName,
    );
  }

  @override
  ResetPasswordPage getPage() =>
      ResetPasswordPage(controller: DiLocator.container.get<ResetPasswordController>(instanceName: _instanceName));
}
