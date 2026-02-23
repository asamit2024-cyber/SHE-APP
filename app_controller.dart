import 'package:flutter/material.dart';

import '../services/app_controller.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, required this.controller});

  final AppController controller;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  bool otpSent = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Authentication')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Secure Sign-in', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text('Phone + OTP verification for emergency identity access.', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 26),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone_rounded)),
            ),
            const SizedBox(height: 14),
            if (otpSent)
              TextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'OTP', prefixIcon: Icon(Icons.lock_rounded)),
              ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () {
                if (!otpSent) {
                  setState(() => otpSent = true);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP sent (demo flow).')));
                } else {
                  Navigator.pushReplacementNamed(context, '/home');
                }
              },
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 52),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                backgroundColor: const Color(0xFFB11226),
              ),
              child: Text(otpSent ? 'Verify OTP' : 'Send OTP'),
            ),
          ],
        ),
      ),
    );
  }
}
