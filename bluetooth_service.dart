import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../models/safety_status.dart';
import '../services/app_controller.dart';
import '../widgets/animated_sos_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/safety_status_chip.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final alert = controller.safetyStatus == SafetyStatus.alert;

        return Scaffold(
          appBar: AppBar(title: const Text('SheShield AI Dashboard')),
          body: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            margin: EdgeInsets.all(alert && controller.flashBorder ? 6 : 0),
            decoration: BoxDecoration(
              border: Border.all(
                color: alert && controller.flashBorder ? Colors.redAccent : Colors.transparent,
                width: 4,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Row(
                  children: [
                    SafetyStatusChip(status: controller.safetyStatus),
                    const Spacer(),
                    if (controller.alertCountdown > 0)
                      Chip(
                        label: Text('Auto SOS in ${controller.alertCountdown}s'),
                        backgroundColor: Colors.red.withOpacity(0.2),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                GlassCard(
                  child: Row(
                    children: [
                      _statusTile(
                        icon: Icons.watch_rounded,
                        label: 'Watch',
                        value: controller.watchConnected ? 'Connected' : 'Disconnected',
                        color: controller.watchConnected ? Colors.green : Colors.orange,
                      ),
                      const SizedBox(width: 12),
                      _statusTile(
                        icon: Icons.hearing_rounded,
                        label: 'AI Listening',
                        value: controller.aiListening ? 'Active' : 'Off',
                        color: controller.aiListening ? Colors.green : Colors.grey,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Center(
                  child: AnimatedSosButton(
                    onPressed: controller.triggerManualSos,
                    alertMode: alert,
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  controller.latestAlertReason.isEmpty
                      ? 'System armed. Tap SOS for immediate emergency action.'
                      : controller.latestAlertReason,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 16),
                if (controller.alertCountdown > 0)
                  OutlinedButton.icon(
                    onPressed: controller.cancelAlertCountdown,
                    icon: const Icon(Icons.cancel_rounded),
                    label: const Text('Cancel Alert Countdown'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  ).animate().shake(duration: 500.ms),
                const SizedBox(height: 18),
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Emergency Engine', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 10),
                      Text('Audio Recording: ${controller.recordingAudio ? 'Running' : 'Idle'}'),
                      Text('Push Alert: ${controller.pushAlertSent ? 'Sent' : 'Pending'}'),
                      Text('Last Maps Link: ${controller.latestMapsLink.isEmpty ? 'N/A' : controller.latestMapsLink}'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _statusTile({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: color.withOpacity(0.12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 2),
            Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}
