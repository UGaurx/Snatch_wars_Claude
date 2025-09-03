import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'dart:math' as math;
import 'game_screen.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> 
    with TickerProviderStateMixin {
  
  late AnimationController _tutorialController;
  late Animation<double> _tutorialPulse;
  
  bool soundEnabled = true;

  @override
  void initState() {
    super.initState();
    _initAnimations();
  }

  void _initAnimations() {
    _tutorialController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _tutorialPulse = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _tutorialController, curve: Curves.easeInOut),
    );

    _tutorialController.repeat();
  }

  @override
  void dispose() {
    _tutorialController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                _buildHeader(),
                const SizedBox(height: 40),
                _buildMainContent(),
                _buildBottomSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close, color: Colors.white, size: 24),
        ),
        Column(
          children: [
            Text(
              'blinkit',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white.withOpacity(0.9),
              ),
            ),
            const Text(
              'Snatch Wars',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                shadows: [
                  Shadow(
                    offset: Offset(1, 1),
                    color: Color(0xFFFF4444),
                    blurRadius: 0,
                  ),
                ],
              ),
            ),
          ],
        ),
        IconButton(
          onPressed: _shareGame,
          icon: const Icon(Icons.ios_share, color: Colors.white, size: 24),
        ),
      ],
    );
  }

  Widget _buildMainContent() {
    return Expanded(
      child: Column(
        children: [
          Text(
            'HOW TO PLAY',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white.withOpacity(0.8),
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
              ),
              child: AnimatedBuilder(
                animation: _tutorialController,
                builder: (context, child) {
                  return _buildTutorial();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTutorial() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                // Demo items
                Positioned(
                  top: 20 + (math.sin(_tutorialPulse.value * 2 * math.pi) * 10),
                  left: 40,
                  child: _buildDemoItem('🍕'),
                ),
                Positioned(
                  top: 60,
                  right: 30,
                  child: _buildDemoItem('🍪'),
                ),
                Positioned(
                  bottom: 40,
                  left: 60,
                  child: _buildDemoItem('📱'),
                ),
                // Hand in center
                Center(
                  child: Transform.scale(
                    scale: 1.0 + (math.sin(_tutorialPulse.value * 4 * math.pi) * 0.1),
                    child: const Text(
                      '✋',
                      style: TextStyle(fontSize: 40),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _tutorialPulse.value < 0.5 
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

  Widget _buildDemoItem(String emoji) {
    return Container(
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
    );
  }

  Widget _buildBottomSection() {
    return Column(
      children: [
        // Sound toggle
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'SOUND',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white.withOpacity(0.9),
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: _toggleSound,
              child: Container(
                width: 50,
                height: 26,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  color: soundEnabled ? Colors.white : Colors.grey[600],
                ),
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 200),
                  alignment: soundEnabled ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    width: 22,
                    height: 22,
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: soundEnabled ? const Color(0xFF4CAF50) : Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              soundEnabled ? 'ON' : 'OFF',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white.withOpacity(0.7),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        // Play button
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: _startGame,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFD700),
              foregroundColor: const Color(0xFF2D1B10),
              elevation: 8,
              shadowColor: Colors.black.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
            ),
            child: const Text(
              'Play now',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _toggleSound() {
    setState(() {
      soundEnabled = !soundEnabled;
    });
    HapticFeedback.lightImpact();
  }

  void _shareGame() {
    HapticFeedback.lightImpact();
  }

  void _startGame() {
    HapticFeedback.mediumImpact();
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const GameScreen()),
    );
  }
}
