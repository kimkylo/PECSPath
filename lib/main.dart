import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';

void main() {
  runApp(const CarwashPECSApp());
}

class CarwashPECSApp extends StatelessWidget {
  const CarwashPECSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PECSPath',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF00897B),
        scaffoldBackgroundColor: const Color(0xFFFFFBF2),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}