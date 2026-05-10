import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCIU6dEhBQY1VEzK4_3KHqtse0pplv2QT4",
            authDomain: "shop-pawtech-skg5uc.firebaseapp.com",
            projectId: "shop-pawtech-skg5uc",
            storageBucket: "shop-pawtech-skg5uc.firebasestorage.app",
            messagingSenderId: "837581746053",
            appId: "1:837581746053:web:ddecd5a35374a17e851eec"));
  } else {
    await Firebase.initializeApp();
  }
}
