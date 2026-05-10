import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAaSUkzYcaCa2SX185wPGADTKONEw6k6so",
            authDomain: "project-pq64xn.firebaseapp.com",
            projectId: "project-pq64xn",
            storageBucket: "project-pq64xn.firebasestorage.app",
            messagingSenderId: "137628499893",
            appId: "1:137628499893:web:c8aedc0f128534f14923fc"));
  } else {
    await Firebase.initializeApp();
  }
}
