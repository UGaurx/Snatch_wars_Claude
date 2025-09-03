import 'package:flutter/material.dart';
import 'dart:math' as math;

class AnimatedTutorial extends StatelessWidget {
  final double animationValue;

  const AnimatedTutorial({
    super.key,
    required this.animationValue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                _buildDemoItem(
                  top: 20 + (math.sin(animationValue * 2 * math.pi) * 10),
                  left: 40 + (math.cos(animationValue * 2 * math.pi) * 8),
                  emoji: '🍕',
                  rotation: animationValue * 0.2,
                ),
                _buildDemoItem(
                  top: 60 + (math.sin(animationValue * 2 * math.pi + 1) * 8),
                  right: 30 + (math.cos(animationValue * 2 * math.pi + 1) * 6),
                  emoji: '🍪',
                  rotation: -animationValue * 0.3,
                ),
                _buildDemoItem(
                  bottom: 40 + (math.sin(animationValue * 2 * math.pi + 2) * 12),
                  left: 60 + (math.cos(animationValue * 2 * math.pi + 2) * 4),
                  emoji: '📱',
                  rotation: animationValue * 0.4,
                ),
                Center(
                  child: Transform.scale(
                    scale: 1.0 + (math.sin(animationValue * 4 * math.pi) * 0.1),
                    child: const SizedBox(
                      width: 50,
                      height: 50,
                      child: Text(
                        '✋',
                        style: TextStyle(fontSize: 40),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Container(
                    width: 80 + (math.sin(animationValue * 3 * math.pi) * 20),
                    height: 80 + (math.sin(animationValue * 3 * math.pi) * 20),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(
                          0.3 * (1 - (math.sin(animationValue * 3 * math.pi).abs()))
                        ),
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            animationValue < 0.5 
              ? 'Earn 1 point every time\nyou snatch an item'
              : 'Tap the hand to snatch',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.white.withOpacity(0.9),
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDemoItem({
    double? top,
    double? bottom,
    double? left,
    double? right,
    required String emoji,
    required double rotation,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Transform.rotate(
        angle: rotation,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(emoji, style: const TextStyle(fontSize: 20)),
          ),
        ),
      ),
    );
  }
}
