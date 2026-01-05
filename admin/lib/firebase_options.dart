
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;


class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBA8edlNrnyQh5H_Ghlr1xQ4SZ49uWfGl4',
    appId: '1:238735834467:android:a30cd5df3df69a4de7e756',
    messagingSenderId: '238735834467',
    projectId: 'hostelfyp-87807',
    databaseURL: 'https://hostelfyp-87807-default-rtdb.firebaseio.com',
    storageBucket: 'hostelfyp-87807.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyC-mo-1brO_TUaW0WLLPNxg-WNM-Ungq-8',
    appId: '1:238735834467:ios:88c44e1b67e09c94e7e756',
    messagingSenderId: '238735834467',
    projectId: 'hostelfyp-87807',
    databaseURL: 'https://hostelfyp-87807-default-rtdb.firebaseio.com',
    storageBucket: 'hostelfyp-87807.firebasestorage.app',
    iosBundleId: 'com.example.hostelpro',
  );

}