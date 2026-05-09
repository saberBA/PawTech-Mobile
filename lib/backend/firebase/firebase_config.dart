import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDTEpJv7mQjrUyFquPsH3xyjhpQw25vfuM",
            authDomain: "pawtech-97vpqa.firebaseapp.com",
            projectId: "pawtech-97vpqa",
            storageBucket: "pawtech-97vpqa.firebasestorage.app",
            messagingSenderId: "1089374424916",
            appId: "1:1089374424916:web:f4d5391eabc9fee3c442c1"));
  } else {
    await Firebase.initializeApp();
  }
}
