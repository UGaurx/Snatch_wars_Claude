import 'package:flutter/material.dart';

class SnatchEffect extends StatelessWidget {
  final double opacity;
  final double scale;

  const SnatchEffect({
    super.key,
    required this.opacity,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFFF4444),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'SNATCH!',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
