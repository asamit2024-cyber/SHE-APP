import 'package:flutter/material.dart';

import '../services/app_controller.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.controller});

  final AppController controller;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int page = 0;

  static const items = [
    (
      icon: Icons.record_voice_over_rounded,
      title: 'AI Voice Threat Detection',
      desc: 'On-device listening analyzes threat words, aggressive sentiment, and risk levels in real-time.',
    ),
    (
      icon: Icons.watch_rounded,
      title: 'Smartwatch Safety Integration',
      desc: 'Connect your smartwatch, monitor vitals, and trigger SOS instantly from your wrist.',
    ),
    (
      icon: Icons.contact_phone_rounded,
      title: 'Trusted Contacts + Auto SOS',
      desc: 'Automatically notify emergency contacts with live location and emergency context.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: items.length,
                onPageChanged: (value) => setState(() => page = value),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 180,
                          width: 180,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(36),
                            gradient: const LinearGradient(
                              colors: [Color(0xFFB11226), Color(0xFFFF4E8A)],
                            ),
                          ),
                          child: Icon(item.icon, size: 82, color: Colors.white),
                        ),
                        const SizedBox(height: 30),
                        Text(item.title,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 14),
                        Text(item.desc, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                items.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: page == i ? 28 : 8,
                  decoration: BoxDecoration(
                    color: page == i ? const Color(0xFFB11226) : Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: FilledButton(
                onPressed: () {
                  if (page < items.length - 1) {
                    _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
                  } else {
                    Navigator.pushReplacementNamed(context, '/auth');
                  }
                },
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  backgroundColor: const Color(0xFFB11226),
                ),
                child: Text(page == items.length - 1 ? 'Get Started' : 'Next'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
