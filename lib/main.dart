import 'package:flutter/material.dart';
import 'screen/splash_screen.dart';

void main() {
  runApp(const EvShowApp());
}

class EvShowApp extends StatelessWidget {
  const EvShowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EVSHOW',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3CC76A)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
    );
  }
}
