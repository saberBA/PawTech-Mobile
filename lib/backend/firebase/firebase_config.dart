import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDpFt00FR2NuAVxNaHGCwupwUHLOl2xdTY",
            authDomain: "paw-tech-gtzb0b.firebaseapp.com",
            projectId: "paw-tech-gtzb0b",
            storageBucket: "paw-tech-gtzb0b.firebasestorage.app",
            messagingSenderId: "103388025431",
            appId: "1:103388025431:web:3c1e9dc4439b01cdd80912",
            measurementId: "G-84SVL4BBXZ"));
  } else {
    await Firebase.initializeApp();
  }
}
