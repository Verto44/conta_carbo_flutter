import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import 'base_controller.dart';

abstract class AsyncController<T extends Object> extends BaseController<T> {
  AsyncController({super.instanceName});
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  String? _errorCode;
  String? get errorCode => _errorCode;

  @protected
  Future<bool> executeAsyncOperation(Future<void> Function() operation, {bool Function()? validate}) async {
    if (isDisposed || _isLoading) return false;
    if (validate != null && !validate()) return false;
    _isLoading = true;
    _errorCode = null;
    notifyListeners();
    try {
      await operation();
      return true;
    } on FirebaseException catch (error) {
      _errorCode = error.code;
      return false;
    } catch (_) {
      _errorCode = 'unknown';
      return false;
    } finally {
      _isLoading = false;
      if (!isDisposed) notifyListeners();
    }
  }
}
