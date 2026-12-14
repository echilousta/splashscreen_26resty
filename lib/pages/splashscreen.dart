import 'dart:async';
import 'package:flutter/material.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Menunggu 3 detik, lalu membuka halaman onboarding.
    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const OnboardingScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4F6),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'lib/assets/bunny_logo.webp',
              width: 190,
              height: 190,
            ),
            const SizedBox(height: 18),
            const Text(
              'BunBun',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3D3436),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Little Bunny, Big Happiness.',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF8D7379),
              ),
            ),
            const SizedBox(height: 35),
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: Color(0xFFE99AAA),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
