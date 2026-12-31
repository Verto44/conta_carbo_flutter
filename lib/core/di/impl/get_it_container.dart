import 'package:get_it/get_it.dart';

import '../i_di_container.dart';

class GetItContainer implements IDiContainer {
  final GetIt _getIt = GetIt.instance;

  @override
  void registerLazySingleton<T extends Object>(DiFactoryFunc<T> factoryFunc, {String? instanceName}) {
    if (!isRegistered<T>(instanceName: instanceName)) {
      _getIt.registerLazySingleton<T>(factoryFunc, instanceName: instanceName);
    }
  }

  @override
  void registerSingleton<T extends Object>(T instance, {String? instanceName}) {
    if (!isRegistered<T>(instanceName: instanceName)) {
      _getIt.registerSingleton<T>(instance, instanceName: instanceName);
    }
  }

  @override
  T get<T extends Object>({String? instanceName}) => _getIt<T>(instanceName: instanceName);

  @override
  bool isRegistered<T extends Object>({String? instanceName}) => _getIt.isRegistered<T>(instanceName: instanceName);

  @override
  void unregister<T extends Object>({String? instanceName}) {
    if (isRegistered<T>(instanceName: instanceName)) {
      _getIt.unregister<T>(instanceName: instanceName);
    }
  }
}
