typedef DiFactoryFunc<T> = T Function();

abstract interface class IDiContainer {
  void registerLazySingleton<T extends Object>(DiFactoryFunc<T> factoryFunc, {String? instanceName});
  void registerSingleton<T extends Object>(T instance, {String? instanceName});
  T get<T extends Object>({String? instanceName});
  bool isRegistered<T extends Object>({String? instanceName});
  void unregister<T extends Object>({String? instanceName});
}
