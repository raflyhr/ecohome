import 'package:flutter/material.dart';
import 'package:ecohome/screens/splash_screen.dart';

void main() {
  runApp(const EcoHomeApp());
}

class EcoHomeApp extends StatelessWidget {
  const EcoHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoHome',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1F4E3A)),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
