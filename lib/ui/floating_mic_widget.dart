import 'package:flutter/material.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'dart:async';

class FloatingMicWidget extends StatefulWidget {
  const FloatingMicWidget({super.key});

  @override
  State<FloatingMicWidget> createState() => _FloatingMicWidgetState();
}

class _FloatingMicWidgetState extends State<FloatingMicWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isListening = false;
  StreamSubscription? _overlayMessageSubscription;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    try {
      _overlayMessageSubscription = FlutterOverlayWindow.overlayListener.listen((message) {
        if (message == 'toggle_listening') {
          _toggleListening();
        } else if (message is bool) {
          setState(() {
            _isListening = message;
          });
        }
      });
    } catch (e) {
      debugPrint('Error listening to overlay messages in FloatingMicWidget: $e');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _overlayMessageSubscription?.cancel();
    super.dispose();
  }

  void _toggleListening() {
    // In this context (overlay), we might just want to reflect state or send a signal
    // If this widget drives the logic, we send data.
    // Assuming the main app handles the actual SpeechToText logic.
    final newState = !_isListening;
    setState(() {
      _isListening = newState;
    });
    FlutterOverlayWindow.shareData(newState ? 'start_listening' : 'stop_listening');
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleListening,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _isListening ? Colors.red.withValues(alpha: 0.7) : Colors.blue.withValues(alpha: 0.7),
              boxShadow: [
                if (_isListening)
                  BoxShadow(
                    color: Colors.red.withValues(alpha: 0.5),
                    blurRadius: _controller.value * 10,
                    spreadRadius: _controller.value * 5,
                  ),
              ],
            ),
            child: const Icon(
              Icons.mic,
              color: Colors.white,
              size: 32,
            ),
          );
        },
      ),
    );
  }
}