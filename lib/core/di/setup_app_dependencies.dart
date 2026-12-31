import 'package:firebase_auth/firebase_auth.dart';

import '../../features/auth/data/repositories/auth_repository.dart';
import '../../features/auth/data/services/firebase_auth_service.dart';
import '../../features/auth/domain/repositories/i_auth_repository.dart';
import '../../features/root/data/services/app_initialization_service.dart';
import 'i_di_container.dart';

void setupAppDependencies(IDiContainer locator) {
  locator.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  locator.registerLazySingleton<FirebaseAuthService>(() => FirebaseAuthService(auth: locator.get<FirebaseAuth>()));
  locator.registerLazySingleton<IAuthRepository>(() => AuthRepository(service: locator.get<FirebaseAuthService>()));
  locator.registerLazySingleton<AppInitializationService>(
    () => AppInitializationService(restoreSession: () => locator.get<IAuthRepository>().restoreSession()),
  );
}
