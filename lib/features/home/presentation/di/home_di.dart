import '../../../../core/di/di_locator.dart';
import '../../../../core/routes/page_dependency.dart';

import 'package:firebase_auth/firebase_auth.dart';

import '../controllers/home_controller.dart';
import '../ui/pages/home_page.dart';

class HomeDI extends PageDependency {
  late final String _instanceName;

  @override
  void init() {
    _instanceName = getInstanceName();
    final locator = DiLocator.container;
    locator.registerSingleton<HomeController>(
      HomeController(name: locator.get<FirebaseAuth>().currentUser?.displayName ?? '', instanceName: _instanceName),
      instanceName: _instanceName,
    );
  }

  @override
  HomePage getPage() => HomePage(controller: DiLocator.container.get<HomeController>(instanceName: _instanceName));
}
