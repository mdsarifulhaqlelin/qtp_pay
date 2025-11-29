import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  static Future<void> initialize() async {
    // If you used FlutterFire CLI you'll have firebase_options.dart — import & use it:
    // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

    // If you didn't, call default initialize (make sure google-services config is added in native projects)
    await Firebase.initializeApp();
    if (kDebugMode) {
      // debug info
      // print('Firebase initialized');
    }
  }
}
