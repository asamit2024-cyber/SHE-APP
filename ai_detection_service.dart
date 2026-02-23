import 'package:flutter/material.dart';

import '../services/app_controller.dart';

class AiMonitoringScreen extends StatelessWidget {
  const AiMonitoringScreen({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('AI Voice Monitoring')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: SwitchListTile(
                  value: controller.aiListening,
                  onChanged: controller.toggleAiMonitoring,
                  title: const Text('Enable voice monitoring'),
                  subtitle: Text(controller.aiStatusText),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: ListTile(
                  leading: const Icon(Icons.analytics_rounded),
                  title: const Text('Detected Threat Level'),
                  subtitle: Text(controller.lastThreatLevel),
                  trailing: _badge(controller.lastThreatLevel),
                ),
              ),
              const SizedBox(height: 12),
              Text('Recent Detection Logs', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              if (controller.detectionLogs.isEmpty)
                const Card(child: Padding(padding: EdgeInsets.all(14), child: Text('No detection logs yet.'))),
              ...controller.detectionLogs.map(
                (log) => Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    title: Text(log.text),
                    subtitle: Text('${log.level} | score ${log.score.toStringAsFixed(2)} | ${log.timestamp}'),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _badge(String level) {
    final color = switch (level) {
      'High' => Colors.red,
      'Medium' => Colors.orange,
      _ => Colors.green,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(level, style: TextStyle(color: color, fontWeight: FontWeight.w700)),
    );
  }
}
