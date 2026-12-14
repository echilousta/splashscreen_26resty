import 'package:flutter/material.dart';
import 'pages/splashscreen.dart';

void main() {
  runApp(const BunBunApp());
}

class BunBunApp extends StatelessWidget {
  const BunBunApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BunBun',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFF4F6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE99AAA),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
