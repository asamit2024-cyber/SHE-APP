import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../services/app_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.controller});

  final AppController controller;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2400), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB11226), Color(0xFFFF4E8A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.22),
                ),
                child: const Icon(Icons.shield_moon_rounded, color: Colors.white, size: 68),
              )
                  .animate()
                  .fadeIn(duration: 700.ms)
                  .scale(duration: 800.ms, curve: Curves.easeOutBack),
              const SizedBox(height: 18),
              const Text(
                'SheShield AI',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                ),
              ).animate().fadeIn(delay: 250.ms),
              const SizedBox(height: 8),
              const Text(
                'Intelligent Women Safety System',
                style: TextStyle(color: Colors.white70, fontSize: 15),
              ).animate().fadeIn(delay: 450.ms),
            ],
          ),
        ),
      ),
    );
  }
}
