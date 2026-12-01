import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Firebase configuration options for Web and Android.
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
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBWa0XtqbVpDHKylmoADe-cnr78t9y-w1E',
    appId: '1:346719897211:web:c07d945b5793afea7584de',
    messagingSenderId: '346719897211',
    projectId: 'eco-home-9689d',
    authDomain: 'eco-home-9689d.firebaseapp.com',
    databaseURL:
        'https://eco-home-9689d-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'eco-home-9689d.firebasestorage.app',
    measurementId: 'G-6DNBJB54Q6',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDgaythIvF9AFhBPqACpC7mdheZcbIj1TQ',
    appId: '1:346719897211:android:18300ef7ff1695817584de',
    messagingSenderId: '346719897211',
    projectId: 'eco-home-9689d',
    databaseURL:
        'https://eco-home-9689d-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'eco-home-9689d.firebasestorage.app',
  );
}
