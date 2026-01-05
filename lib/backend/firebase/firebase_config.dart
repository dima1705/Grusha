import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDNIr4_8Vxk-pGvaCKruAQANkfCm81szM8",
            authDomain: "r-bgrushapro-xqprbj.firebaseapp.com",
            projectId: "r-bgrushapro-xqprbj",
            storageBucket: "r-bgrushapro-xqprbj.firebasestorage.app",
            messagingSenderId: "1055888405741",
            appId: "1:1055888405741:web:04002fe135b8b3b6a048e4"));
  } else {
    await Firebase.initializeApp();
  }
}
