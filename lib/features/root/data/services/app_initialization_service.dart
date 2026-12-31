import 'package:firebase_core/firebase_core.dart';

import '../../../../firebase_options.dart';

class AppInitializationService {
  AppInitializationService({required this.restoreSession});

  final Future<bool> Function() restoreSession;

  Future<bool> initializeFirebaseAndRestoreSession() async {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    }
    return restoreSession();
  }
}
