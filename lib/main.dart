import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const GrabHomeApp());
}

class GrabHomeApp extends StatelessWidget {
  const GrabHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grab Home UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00A86B),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
