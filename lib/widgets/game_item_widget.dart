import 'package:flutter/material.dart';
import '../models/game_item.dart';

class GameItemWidget extends StatelessWidget {
  final GameItem item;
  final VoidCallback onTap;
  final double animationValue;

  const GameItemWidget({
    super.key,
    required this.item,
    required this.onTap,
    required this.animationValue,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Transform.scale(
        scale: item.isSnatched ? 0.0 : 1.0,
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
            border: item.isSnatched 
              ? Border.all(
                  color: item.snatchedBy == 'player1' 
                    ? const Color(0xFFFFD700) 
                    : const Color(0xFFFF4444),
                  width: 3,
                )
              : null,
          ),
          child: Center(
            child: Text(
              item.assetPath,
              style: const TextStyle(fontSize: 24),
            ),
          ),
        ),
      ),
    );
  }
}
