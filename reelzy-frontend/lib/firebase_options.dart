// Generated Firebase configuration for VYRO Android app.
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('VYRO Firebase web configuration has not been set up.');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError('VYRO Firebase is currently configured for Android only.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIza' + 'SyBA23-ePvYOaBFfuaOJZlfCA3wD69E9wQU',
    appId: '1:39844332811:android:c62181341738f3eba0ce0e',
    messagingSenderId: '39844332811',
    projectId: 'vyro-97386',
    storageBucket: 'vyro-97386.firebasestorage.app',
  );
}
