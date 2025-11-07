import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:grocery_user_panel/Views/Splash/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
        apiKey: "AIzaSyDEFkDK97ETbjmoQeqrjHF8AR66wQy8ats",
        appId: "1:313489326662:android:5ca3f71b4d4e7e291dc047",
        messagingSenderId: "313489326662",
        projectId: "groceryuser-346ce",
        storageBucket: "groceryuser-346ce.firebasestorage.app"),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grocery App',
      home: const SplashScreen(),
    );
  }
}
