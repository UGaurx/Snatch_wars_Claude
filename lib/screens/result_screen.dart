import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/player.dart';
import '../models/game_state.dart';
import '../utils/colors.dart';
import 'home_screen.dart';
import 'game_screen.dart';

class ResultScreen extends StatefulWidget {
  final String winner;
  final Player player1;
  final Player player2;
  final GameState gameState;

  const ResultScreen({
    super.key,
    required this.winner,
    required this.player1,
    required this.player2,
    required this.gameState,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with TickerProviderStateMixin {
  late AnimationController _titleController;
  late AnimationController _winnerController;
  late AnimationController _scoreController;
  late AnimationController _buttonController;
  late AnimationController _crownController;

  late Animation<double> _titleScale;
  late Animation<double> _winnerOpacity;
  late Animation<double> _scoreSlide;
  late Animation<double> _buttonBounce;
  late Animation<double> _crownRotation;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _playResultAnimations();
  }

  void _initAnimations() {
    _titleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _titleScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _titleController, curve: Curves.elasticOut),
    );

    _winnerController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _winnerOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _winnerController, curve: Curves.easeInOut),
    );

    _scoreController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _scoreSlide = Tween<double>(begin: 50.0, end: 0.0).animate(
      CurvedAnimation(parent: _scoreController, curve: Curves.easeOut),
    );

    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _buttonBounce = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.bounceOut),
    );

    _crownController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _crownRotation = Tween<double>(begin: 0.0, end: 0.1).animate(
      CurvedAnimation(parent: _crownController, curve: Curves.easeInOut),
    );
  }

  void _playResultAnimations() async {
    _titleController.forward();

    await Future.delayed(const Duration(milliseconds: 300));
    _winnerController.forward();

    _crownController.repeat(reverse: true);

    await Future.delayed(const Duration(milliseconds: 500));
    _scoreController.forward();

    await Future.delayed(const Duration(milliseconds: 300));
    _buttonController.forward();

    HapticFeedback.heavyImpact();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _winnerController.dispose();
    _scoreController.dispose();
    _buttonController.dispose();
    _crownController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildTitle(),
                    const SizedBox(height: 40),
                    _buildWinnerAnnouncement(),
                    const SizedBox(height: 60),
                    _buildScoreDisplay(),
                    const SizedBox(height: 60),
                    _buildPlayAgainButton(),
                    const SizedBox(height: 20),
                    _buildMainMenuLink(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return AnimatedBuilder(
      animation: _titleController,
      builder: (context, child) {
        return Transform.scale(
          scale: _titleScale.value,
          child: Text(
            'Game Over',
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.w900,
              color: const Color(0xFFFFD700),
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
                Shadow(
                  color: const Color(0xFFFF8C00),
                  blurRadius: 0,
                  offset: const Offset(2, 2),
                ),
              ],
              letterSpacing: 1.0,
            ),
          ),
        );
      },
    );
  }

  Widget _buildWinnerAnnouncement() {
    return AnimatedBuilder(
      animation: Listenable.merge([_winnerController, _crownController]),
      builder: (context, child) {
        return Opacity(
          opacity: _winnerOpacity.value,
          child: Column(
            children: [
              Transform.rotate(
                angle: _crownRotation.value,
                child: const Text('👑', style: TextStyle(fontSize: 40)),
              ),
              const SizedBox(height: 16),
              Text(
                _getWinnerText(),
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: _getWinnerColor(),
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildScoreDisplay() {
    return AnimatedBuilder(
      animation: _scoreController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _scoreSlide.value),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: widget.winner == 'player1'
                      ? const Color(0xFFFFD700)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: widget.winner == 'player1'
                        ? const Color(0xFFFFD700)
                        : const Color(0xFFFFD700).withOpacity(0.3),
                    width: 3,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Player 1',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: widget.winner == 'player1'
                            ? Colors.black
                            : const Color(0xFFFFD700),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${widget.player1.score}',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: widget.winner == 'player1'
                            ? Colors.black
                            : const Color(0xFFFFD700),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 40),
              Column(
                children: [
                  Text(
                    'Player 2',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: widget.winner == 'player2'
                          ? const Color(0xFFFF4444)
                          : const Color(0xFF64B5F6),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.player2.score}',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: widget.winner == 'player2'
                          ? const Color(0xFFFF4444)
                          : const Color(0xFF64B5F6),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPlayAgainButton() {
    return AnimatedBuilder(
      animation: _buttonController,
      builder: (context, child) {
        return Transform.scale(
          scale: _buttonBounce.value,
          child: SizedBox(
            width: MediaQuery.of(context).size.width - 48,
            height: 56,
            child: ElevatedButton(
              onPressed: _buttonBounce.value > 0.8 ? _playAgain : null,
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
                'Play Again',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMainMenuLink() {
    return TextButton(
      onPressed: _goToMainMenu,
      child: Text(
        'Main Menu',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.white.withOpacity(0.8),
          decoration: TextDecoration.underline,
          decorationColor: Colors.white.withOpacity(0.8),
        ),
      ),
    );
  }

  String _getWinnerText() {
    switch (widget.winner) {
      case 'player1':
        return 'Player 1\nWins!';
      case 'player2':
        return 'Player 2\nWins!';
      default:
        return 'It\'s a\nTie!';
    }
  }

  Color _getWinnerColor() {
    switch (widget.winner) {
      case 'player1':
        return const Color(0xFFFF8C00);
      case 'player2':
        return const Color(0xFFFF4444);
      default:
        return Colors.white;
    }
  }

  void _playAgain() {
    HapticFeedback.mediumImpact();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const GameScreen()),
    );
  }

  void _goToMainMenu() {
    HapticFeedback.lightImpact();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const HomeScreen()),
      (route) => false,
    );
  }
}
  