import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for Creation Car Care project
/// Configured for Firebase Project: creation-car-care-c702b
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux.',
        );
      default:
        return android;
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBTqSd_CPfB9i40XJk1RTrdLg7kem7MLLo',
    appId: '1:971077747821:android:78cde99904d77b76ca6b64',
    messagingSenderId: '971077747821',
    projectId: 'creation-car-care-c702b',
    storageBucket: 'creation-car-care-c702b.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBTqSd_CPfB9i40XJk1RTrdLg7kem7MLLo',
    appId: '1:971077747821:web:78cde99904d77b76ca6b64',
    messagingSenderId: '971077747821',
    projectId: 'creation-car-care-c702b',
    storageBucket: 'creation-car-care-c702b.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBTqSd_CPfB9i40XJk1RTrdLg7kem7MLLo',
    appId: '1:971077747821:ios:78cde99904d77b76ca6b64',
    messagingSenderId: '971077747821',
    projectId: 'creation-car-care-c702b',
    storageBucket: 'creation-car-care-c702b.firebasestorage.app',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBTqSd_CPfB9i40XJk1RTrdLg7kem7MLLo',
    appId: '1:971077747821:ios:78cde99904d77b76ca6b64',
    messagingSenderId: '971077747821',
    projectId: 'creation-car-care-c702b',
    storageBucket: 'creation-car-care-c702b.firebasestorage.app',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBTqSd_CPfB9i40XJk1RTrdLg7kem7MLLo',
    appId: '1:971077747821:web:78cde99904d77b76ca6b64',
    messagingSenderId: '971077747821',
    projectId: 'creation-car-care-c702b',
    storageBucket: 'creation-car-care-c702b.firebasestorage.app',
  );
}
