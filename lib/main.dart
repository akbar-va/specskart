import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const LenskartApp());
}

class LenskartApp extends StatelessWidget {
  const LenskartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lenskart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00BAC6),
          primary: const Color(0xFF000042),
          secondary: const Color(0xFF00BAC6),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F9FC),
      ),
      home: const HomeScreen(),
    );
  }
}
