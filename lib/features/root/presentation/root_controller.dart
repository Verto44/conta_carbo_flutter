import '../../../core/controllers/async_controller.dart';
import '../../../core/routes/app_routes.dart';

class RootController extends AsyncController<RootController> {
  RootController({required this.restoreSession, super.instanceName});

  final Future<bool> Function() restoreSession;
  bool _authenticated = false;
  bool get authenticated => _authenticated;
  String? _destinationRoute;
  String? get destinationRoute => _destinationRoute;
  bool get hasInitializationFailed => !isLoading && errorCode != null;

  Future<bool> initializeAppSession() => executeAsyncOperation(() async {
    _destinationRoute = null;
    _authenticated = await restoreSession();
    _destinationRoute = _authenticated ? AppRoutes.home : AppRoutes.login;
  });
}
