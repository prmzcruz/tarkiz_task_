import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;
  const GradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.center,
          colors: [
            Color(0xFF00C6A7), // Top teal/aqua
            Color(0xFFFFFFFF), // Fade to white at bottom
          ],
          stops: [0.0, 1.0], // full smooth fade
        ),
      ),
      child: child,
    );
  }
}
