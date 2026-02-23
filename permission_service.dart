import 'package:flutter/material.dart';

import '../services/app_controller.dart';
import '../widgets/glass_card.dart';

class SmartwatchScreen extends StatelessWidget {
  const SmartwatchScreen({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Smartwatch Integration')),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Connection Status', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    Text(controller.watchConnected ? 'Connected' : 'Not Connected'),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: controller.connectWatch,
                      icon: const Icon(Icons.bluetooth_connected_rounded),
                      label: const Text('Connect via Bluetooth'),
                    ),
                    const SizedBox(height: 14),
                    LinearProgressIndicator(value: controller.watchBattery / 100),
                    const SizedBox(height: 6),
                    Text('Battery: ${controller.watchBattery}%'),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: SwitchListTile(
                  value: controller.sosFromWatchEnabled,
                  onChanged: controller.setWatchSosEnabled,
                  title: const Text('Enable SOS trigger from watch button'),
                ),
              ),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: SwitchListTile(
                  value: controller.heartRateMonitoring,
                  onChanged: controller.setHeartRateMonitoring,
                  title: const Text('Enable heart rate monitoring'),
                  subtitle: const Text('Auto-check if heart rate spikes above threshold.'),
                ),
              ),
              const SizedBox(height: 10),
              Text('Live Heart Rate: ${controller.heartRate} bpm', style: Theme.of(context).textTheme.titleMedium),
              Slider(
                min: 60,
                max: 170,
                value: controller.heartRate.toDouble().clamp(60, 170),
                onChanged: (value) => controller.updateHeartRate(value.round()),
              ),
              OutlinedButton.icon(
                onPressed: controller.triggerSosFromWatchButton,
                icon: const Icon(Icons.sos_rounded),
                label: const Text('Simulate Watch SOS Button'),
              ),
            ],
          ),
        );
      },
    );
  }
}
