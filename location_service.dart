import 'package:flutter/material.dart';

import '../services/app_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Settings')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: SwitchListTile(
                  value: controller.darkMode,
                  onChanged: controller.toggleDarkMode,
                  title: const Text('Dark mode'),
                ),
              ),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: ListTile(
                  leading: const Icon(Icons.security_rounded),
                  title: const Text('Request permissions again'),
                  onTap: controller.requestPermissions,
                ),
              ),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: ListTile(
                  leading: const Icon(Icons.sos_rounded),
                  title: const Text('Trigger test auto-alert'),
                  onTap: () => controller.startAlertCountdown(),
                ),
              ),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: ListTile(
                  leading: const Icon(Icons.storage_rounded),
                  title: const Text('Local emergency records'),
                  subtitle: Text('${controller.emergencyCache.length} events cached locally'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
