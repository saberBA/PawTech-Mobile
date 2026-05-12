import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyASlrJD8SjeZVs7aItEWZqKWmkPW3H9lcA",
            authDomain: "pawtech-5w1tfs.firebaseapp.com",
            projectId: "pawtech-5w1tfs",
            storageBucket: "pawtech-5w1tfs.firebasestorage.app",
            messagingSenderId: "1003213291144",
            appId: "1:1003213291144:web:9160d42159e67c1d31e93d"));
  } else {
    await Firebase.initializeApp();
  }
}
