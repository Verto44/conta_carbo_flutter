import '../../../../../core/di/di_locator.dart';
import '../../../../../core/routes/page_dependency.dart';
import '../../../domain/repositories/i_auth_repository.dart';
import '../controllers/create_account_controller.dart';
import '../ui/pages/create_account_page.dart';

class CreateAccountDI extends PageDependency {
  late final String _instanceName;

  @override
  void init() {
    _instanceName = getInstanceName();
    final locator = DiLocator.container;
    locator.registerSingleton<CreateAccountController>(
      CreateAccountController(
        repository: locator.get<IAuthRepository>(),
        instanceName: _instanceName,
      ),
      instanceName: _instanceName,
    );
  }

  @override
  CreateAccountPage getPage() => CreateAccountPage(
    controller: DiLocator.container.get<CreateAccountController>(
      instanceName: _instanceName,
    ),
  );
}
