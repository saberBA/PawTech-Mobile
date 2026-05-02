import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBjggxjbyZnvHNPHZe0IF8pWEFtmMw04ko",
            authDomain: "pawtechh-gsb82c.firebaseapp.com",
            projectId: "pawtechh-gsb82c",
            storageBucket: "pawtechh-gsb82c.firebasestorage.app",
            messagingSenderId: "456267687118",
            appId: "1:456267687118:web:b38a59d6069343381c5c9f"));
  } else {
    await Firebase.initializeApp();
  }
}
