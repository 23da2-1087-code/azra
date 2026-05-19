import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'Firebase options are configured for Android and Web only.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyARilRuitBhUsHkjl_Y7apCdttkHQ3BA94',
    appId: '1:495628207597:android:3a309f2ce1ac9acdfe53e4',
    messagingSenderId: '495628207597',
    projectId: 'azra-text',
    authDomain: 'azra-text.firebaseapp.com',
    storageBucket: 'azra-text.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyARilRuitBhUsHkjl_Y7apCdttkHQ3BA94',
    appId: '1:495628207597:android:3a309f2ce1ac9acdfe53e4',
    messagingSenderId: '495628207597',
    projectId: 'azra-text',
    storageBucket: 'azra-text.firebasestorage.app',
  );
}
