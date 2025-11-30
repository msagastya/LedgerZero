import 'package:flutter/material.dart';

class BiometricLockScreen extends StatefulWidget {
  final VoidCallback onAuthenticated;
  final String message; // New parameter for message

  const BiometricLockScreen({
    super.key,
    required this.onAuthenticated,
    this.message = 'Please authenticate to continue.', // Default message
  });

  @override
  State<BiometricLockScreen> createState() => _BiometricLockScreenState();
}

class _BiometricLockScreenState extends State<BiometricLockScreen> {
  // Remove _auth and _message as they are now managed by AuthGate

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(widget.message), // Use the message from the widget
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: widget.onAuthenticated, // Directly call onAuthenticated
              child: const Text('Authenticate'),
            ),
          ],
        ),
      ),
    );
  }
}
