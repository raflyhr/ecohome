import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:ecohome/firebase_options.dart';
import 'package:ecohome/screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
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
