import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import './screen/home.dart';
import './screen/login.dart'; // ✅ NEW IMPORT

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ToDo App',

      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.white,
      ),

      // 🔥 START FROM LOGIN PAGE
      home: const LoginPage(),
    );
  }
}
