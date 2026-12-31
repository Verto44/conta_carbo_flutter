import '../../../../core/di/di_locator.dart';
import '../../../../core/routes/page_dependency.dart';
import '../../data/services/app_initialization_service.dart';
import '../root_controller.dart';
import '../root_page.dart';

class RootDI extends PageDependency {
  late final String _instanceName;

  @override
  void init() {
    _instanceName = getInstanceName();
    final locator = DiLocator.container;
    locator.registerSingleton<RootController>(
      RootController(
        restoreSession: locator.get<AppInitializationService>().initializeFirebaseAndRestoreSession,
        instanceName: _instanceName,
      ),
      instanceName: _instanceName,
    );
  }

  @override
  RootPage getPage() => RootPage(controller: DiLocator.container.get<RootController>(instanceName: _instanceName));
}
