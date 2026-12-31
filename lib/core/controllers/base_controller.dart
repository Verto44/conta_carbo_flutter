import 'package:flutter/foundation.dart';

import '../di/di_locator.dart';

abstract class BaseController<T extends Object> extends ChangeNotifier {
  BaseController({this.instanceName});

  final String? instanceName;
  bool _isDisposed = false;
  bool get isDisposed => _isDisposed;

  @override
  void notifyListeners() {
    if (!_isDisposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    if (instanceName != null && DiLocator.container.isRegistered<T>(instanceName: instanceName)) {
      // A manually constructed controller must not unregister another instance.
      if (identical(DiLocator.container.get<T>(instanceName: instanceName), this)) {
        DiLocator.container.unregister<T>(instanceName: instanceName);
      }
    }
    super.dispose();
  }
}
