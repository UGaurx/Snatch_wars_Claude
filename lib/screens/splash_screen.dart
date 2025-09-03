import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
import 'home_screen.dart';
import '../utils/colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> 
    with TickerProviderStateMixin {
  
  late AnimationController _logoController;
  late AnimationController _handsController;
  late AnimationController _itemsController;
  
  late Animation<double> _logoScale;
  late Animation<double> _handsRotation;
  late Animation<double> _itemsFloat;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _startSplashSequence();
  }

  void _initAnimations() {
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _logoScale = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));

    _handsController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _handsRotation = Tween<double>(
      begin: -0.1,
      end: 0.1,
    ).animate(CurvedAnimation(
      parent: _handsController,
      curve: Curves.easeInOut,
    ));

    _itemsController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );
    
    _itemsFloat = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _itemsController,
      curve: Curves.easeInOut,
    ));
  }

  void _startSplashSequence() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _logoController.forward();
    
    await Future.delayed(const Duration(milliseconds: 500));
    _handsController.repeat(reverse: true);
    
    await Future.delayed(const Duration(milliseconds: 200));
    _itemsController.repeat(reverse: true);
    
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _handsController.dispose();
    _itemsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _logoController,
          _handsController,
          _itemsController,
        ]),
        builder: (context, child) {
          return Container(
            decoration: const BoxDecoration(
              gradient: AppColors.backgroundGradient,
            ),
            child: Stack(
              children: [
                _buildFloatingItems(),
                Center(
                  child: Transform.scale(
                    scale: _logoScale.value,
                    child: _buildLogo(),
                  ),
                ),
                _buildAnimatedHands(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLogo() {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Shadow effect
        Transform.translate(
          offset: const Offset(4, 4),
          child: _buildLogoText(color: Colors.black.withOpacity(0.3)),
        ),
        // Main logo
        _buildLogoText(
          color: Colors.white,
          strokeColor: const Color(0xFFFF4444),
        ),
      ],
    );
  }

  Widget _buildLogoText({required Color color, Color? strokeColor}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Snatch',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.w900,
            color: color,
            height: 0.9,
            shadows: strokeColor != null ? [
              Shadow(offset: const Offset(-1, -1), color: strokeColor),
              Shadow(offset: const Offset(1, -1), color: strokeColor),
              Shadow(offset: const Offset(-1, 1), color: strokeColor),
              Shadow(offset: const Offset(1, 1), color: strokeColor),
            ] : [],
          ),
        ),
        Text(
          'Wars',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.w900,
            color: color,
            height: 0.9,
            shadows: strokeColor != null ? [
              Shadow(offset: const Offset(-1, -1), color: strokeColor),
              Shadow(offset: const Offset(1, -1), color: strokeColor),
              Shadow(offset: const Offset(-1, 1), color: strokeColor),
              Shadow(offset: const Offset(1, 1), color: strokeColor),
            ] : [],
          ),
        ),
      ],
    );
  }

  Widget _buildAnimatedHands() {
    return Stack(
      children: [
        Positioned(
          top: MediaQuery.of(context).size.height * 0.35,
          left: MediaQuery.of(context).size.width * 0.2,
          child: Transform.rotate(
            angle: -0.3 + _handsRotation.value,
            child: _buildHand(color: const Color(0xFFFF4444), size: 60),
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).size.height * 0.55,
          right: MediaQuery.of(context).size.width * 0.2,
          child: Transform.rotate(
            angle: 2.8 - _handsRotation.value,
            child: _buildHand(color: const Color(0xFFFF8C00), size: 60),
          ),
        ),
      ],
    );
  }

  Widget _buildHand({required Color color, required double size}) {
    return Container(
      width: size,
      height: size,
      child: CustomPaint(
        painter: HandPainter(color: color),
      ),
    );
  }

  Widget _buildFloatingItems() {
    return Stack(
      children: [
        Positioned(
          top: 100 + (math.sin(_itemsFloat.value * 2 * math.pi) * 10),
          left: 30 + (math.cos(_itemsFloat.value * 2 * math.pi) * 5),
          child: Transform.rotate(
            angle: _itemsFloat.value * 0.2,
            child: _buildFloatingSnack(color: const Color(0xFFD4AF37), size: 25),
          ),
        ),
        Positioned(
          top: 120 + (math.sin(_itemsFloat.value * 2 * math.pi + 1) * 8),
          right: 40 + (math.cos(_itemsFloat.value * 2 * math.pi + 1) * 6),
          child: Transform.rotate(
            angle: -_itemsFloat.value * 0.3,
            child: _buildFloatingSnack(color: const Color(0xFFFF8C00), size: 20),
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingSnack({required Color color, required double size}) {
    return Container(
      width: size,
      height: size,
      child: CustomPaint(
        painter: TrianglePainter(color: color),
      ),
    );
  }
}

class HandPainter extends CustomPainter {
  final Color color;
  HandPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..style = PaintingStyle.fill;
    final path = Path();
    
    // Simple hand shape
    path.addRRect(RRect.fromRectAndRadius(
      Rect.fromLTWH(size.width * 0.2, size.height * 0.4, 
                    size.width * 0.6, size.height * 0.5),
      Radius.circular(size.width * 0.1),
    ));
    
    // Fingers
    for (int i = 0; i < 4; i++) {
      final fingerX = size.width * 0.25 + (i * size.width * 0.125);
      path.addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(fingerX, size.height * 0.1, 
                      size.width * 0.1, size.height * 0.35),
        Radius.circular(size.width * 0.05),
      ));
    }
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(HandPainter oldDelegate) => false;
}

class TrianglePainter extends CustomPainter {
  final Color color;
  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..style = PaintingStyle.fill;
    final path = Path();
    path.moveTo(size.width * 0.5, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(TrianglePainter oldDelegate) => false;
}
