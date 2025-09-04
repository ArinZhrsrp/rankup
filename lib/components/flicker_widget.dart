import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

/// A reusable widget that applies a short "flicker" effect
/// before becoming static.
///
/// Example:
/// ```dart
/// FlickerWidget(
///   child: Text(
///     "WELCOME",
///     style: TextStyle(
///       fontSize: 32,
///       fontWeight: FontWeight.bold,
///       color: Colors.cyanAccent,
///     ),
///   ),
///   flickerDuration: Duration(milliseconds: 1500),
///   onFinish: () {
///     print("Flicker finished!");
///   },
/// )
/// ```
class FlickerWidget extends StatefulWidget {
  final Widget child;
  final Duration flickerDuration;
  final VoidCallback? onFinish;

  const FlickerWidget({
    super.key,
    required this.child,
    this.flickerDuration = const Duration(milliseconds: 1200),
    this.onFinish,
  });

  @override
  State<FlickerWidget> createState() => _FlickerWidgetState();
}

class _FlickerWidgetState extends State<FlickerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();
  bool finished = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    )..repeat();

    Future.delayed(widget.flickerDuration, () {
      if (mounted) {
        setState(() => finished = true);
        _controller.stop();
        widget.onFinish?.call();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (finished) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        // Randomize opacity to simulate flicker
        double opacity = _random.nextBool() ? 1.0 : 0.5;
        return Opacity(opacity: opacity, child: child);
      },
      child: widget.child,
    );
  }
}
