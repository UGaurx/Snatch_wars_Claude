import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'dart:math' as math;
import '../models/game_item.dart';
import '../models/player.dart';
import '../models/game_state.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';
import 'result_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> 
    with TickerProviderStateMixin {
  
  late GameState gameState;
  List<GameItem> gameItems = [];
  late Player player1;
  late Player player2;
  
  late AnimationController _handController;
  late AnimationController _snatchController;
  late AnimationController _itemSpawnController;
  
  late Animation<double> _handScale;
  late Animation<double> _snatchOpacity;
  late Animation<double> _itemPulse;
  
  Timer? gameTimer;
  Timer? itemSpawner;
  int timeRemaining = 60;
  double gameAreaSize = 280;
  Offset? lastTapPosition;
  List<Widget> activeEffects = [];

  @override
  void initState() {
    super.initState();
    _initGame();
    _initAnimations();
    _startGame();
  }

  void _initGame() {
    player1 = Player(
      id: 'player1',
      name: 'YELLOW',
      color: const Color(0xFFFFD700),
    );
    
    player2 = Player(
      id: 'player2', 
      name: 'RED',
      color: const Color(0xFFFF4444),
    );
    
    gameState = const GameState(phase: GamePhase.countdown, timeRemaining: 60);
  }

  void _initAnimations() {
    _handController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    _handScale = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(parent: _handController, curve: Curves.elasticOut),
    );

    _snatchController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _snatchOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _snatchController, curve: Curves.easeOut),
    );

    _itemSpawnController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _itemPulse = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _itemSpawnController, curve: Curves.easeInOut),
    );

    _itemSpawnController.repeat();
  }

  void _startGame() async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    setState(() {
      gameState = gameState.copyWith(phase: GamePhase.playing);
    });

    _spawnInitialItems();
    _startGameTimer();
    _startItemSpawner();
  }

  void _startGameTimer() {
    gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        timeRemaining--;
        if (timeRemaining <= 0) {
          _endGame();
        }
      });
    });
  }

  void _startItemSpawner() {
    itemSpawner = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (gameItems.length < 8 && gameState.phase == GamePhase.playing) {
        _spawnNewItem();
      }
    });
  }

  void _spawnInitialItems() {
    final items = _getRandomGameItems(5);
    setState(() {
      gameItems = items;
    });
  }

  void _spawnNewItem() {
    final newItem = _createRandomItem();
    setState(() {
      gameItems.add(newItem);
    });
  }

  List<GameItem> _getRandomGameItems(int count) {
    final List<Map<String, dynamic>> itemsData = [
      {'name': 'Chocolate', 'emoji': '🍫'},
      {'name': 'Chips', 'emoji': '🍟'},
      {'name': 'Cookie', 'emoji': '🍪'},
      {'name': 'Candy', 'emoji': '🍬'},
      {'name': 'Pizza', 'emoji': '🍕'},
      {'name': 'Donut', 'emoji': '🍩'},
      {'name': 'Star', 'emoji': '⭐'},
      {'name': 'Lollipop', 'emoji': '🍭'},
    ];

    final random = math.Random();
    List<GameItem> items = [];
    
    for (int i = 0; i < count; i++) {
      final itemData = itemsData[random.nextInt(itemsData.length)];
      final position = _getRandomPosition();
      
      items.add(GameItem(
        id: 'item_$i',
        name: itemData['name'] ?? '',
        assetPath: itemData['emoji'],
        category: ItemCategory.food,
        x: position.dx,
        y: position.dy,
      ));
    }
    
    return items;
  }

  GameItem _createRandomItem() {
    final itemsData = [
      {'name': 'Chocolate', 'emoji': '🍫'},
      {'name': 'Chips', 'emoji': '🍟'},
      {'name': 'Cookie', 'emoji': '🍪'},
      {'name': 'Candy', 'emoji': '🍬'},
      {'name': 'Pizza', 'emoji': '🍕'},
    ];
    
    final random = math.Random();
    final itemData = itemsData[random.nextInt(itemsData.length)];
    final position = _getRandomPosition();
    
    return GameItem(
      id: 'item_${DateTime.now().millisecondsSinceEpoch}',
      name: itemData['name'] ?? '',
      assetPath: itemData['emoji'] ?? '',
      category: ItemCategory.food,
      x: position.dx,
      y: position.dy,
    );
  }

  Offset _getRandomPosition() {
    final random = math.Random();
    final centerX = gameAreaSize / 2;
    final centerY = gameAreaSize / 2;
    final radius = (gameAreaSize / 2) - 40;
    
    final angle = random.nextDouble() * 2 * math.pi;
    final distance = random.nextDouble() * radius;
    
    final x = centerX + distance * math.cos(angle);
    final y = centerY + distance * math.sin(angle);
    
    return Offset(x, y);
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    itemSpawner?.cancel();
    _handController.dispose();
    _snatchController.dispose();
    _itemSpawnController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  _buildTopHeader(),
                  Expanded(child: _buildGameArea()),
                  _buildBottomHeader(),
                ],
              ),
              ...activeEffects,
              if (lastTapPosition != null) _buildHandOverlay(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close, color: Colors.white, size: 24),
          ),
          Transform.rotate(
            angle: math.pi,
            child: Column(
              children: [
                Text(
                  player2.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: player2.color,
                    letterSpacing: 1.0,
                  ),
                ),
                Text(
                  'PLAYER 2',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.volume_up, color: Colors.white, size: 24),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$timeRemaining',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGameArea() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: GestureDetector(
          onTapDown: (details) => _handleTap(details.localPosition),
          child: Container(
            width: gameAreaSize,
            height: gameAreaSize,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 2,
              ),
            ),
            child: Stack(
              children: [
                ...gameItems.map((item) => _buildGameItem(item)),
                if (gameState.phase == GamePhase.countdown) _buildCountdown(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGameItem(GameItem item) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 200),
      left: item.x - 25,
      top: item.y - 25,
      child: GestureDetector(
        onTap: () => _snatchItem(item),
        child: AnimatedBuilder(
          animation: _itemSpawnController,
          builder: (context, child) {
            return Transform.scale(
              scale: item.isSnatched ? 0.0 : 1.0 + (math.sin(_itemPulse.value * 2 * math.pi) * 0.05),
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
                        color: item.snatchedBy == 'player1' ? player1.color : player2.color,
                        width: 3,
                      )
                    : null,
                ),
                child: Center(
                  child: Text(item.assetPath, style: const TextStyle(fontSize: 24)),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBottomHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: player1.color,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${player1.score}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: player2.color,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${player2.score}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Column(
            children: [
              const Text('✋', style: TextStyle(fontSize: 24)),
              const SizedBox(height: 4),
              Text(
                'PLAYER 1',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
              Text(
                player1.name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: player1.color,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCountdown() {
    return const Center(
      child: Text(
        'GET READY!',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildHandOverlay() {
    return AnimatedBuilder(
      animation: _handController,
      builder: (context, child) {
        return Positioned(
          left: lastTapPosition!.dx - 25,
          top: lastTapPosition!.dy - 25,
          child: Transform.scale(
            scale: _handScale.value,
            child: const SizedBox(
              width: 50,
              height: 50,
              child: Text(
                '✋',
                style: TextStyle(fontSize: 40, color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );
      },
    );
  }

  void _handleTap(Offset localPosition) {
    if (gameState.phase != GamePhase.playing) return;
    
    setState(() {
      lastTapPosition = localPosition;
    });
    
    _handController.forward().then((_) {
      _handController.reset();
      setState(() {
        lastTapPosition = null;
      });
    });
    
    for (final item in gameItems) {
      if (!item.isSnatched && _isPointInItem(localPosition, item)) {
        _snatchItem(item);
        break;
      }
    }
    
    HapticFeedback.lightImpact();
  }

  bool _isPointInItem(Offset point, GameItem item) {
    final itemCenter = Offset(item.x, item.y);
    final distance = (point - itemCenter).distance;
    return distance <= 25;
  }

  void _snatchItem(GameItem item) {
    if (item.isSnatched || gameState.phase != GamePhase.playing) return;
    
    final random = math.Random();
    final snatchedBy = random.nextBool() ? 'player1' : 'player2';
    
    setState(() {
      item.isSnatched = true;
      item.snatchedBy = snatchedBy;
      item.snatchTime = DateTime.now();
      
      if (snatchedBy == 'player1') {
        player1.score++;
      } else {
        player2.score++;
      }
    });
    
    _showSnatchEffect(item);
    _showScorePopup(item);
    
    Timer(const Duration(milliseconds: 500), () {
      setState(() {
        gameItems.removeWhere((i) => i.id == item.id);
      });
    });
    
    HapticFeedback.mediumImpact();
  }

  void _showSnatchEffect(GameItem item) {
    final effect = Positioned(
      left: item.x - 50,
      top: item.y - 30,
      child: AnimatedBuilder(
        animation: _snatchController,
        builder: (context, child) {
          return Opacity(
            opacity: _snatchOpacity.value,
            child: Transform.scale(
              scale: 1.0 + (1.0 - _snatchOpacity.value) * 0.5,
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
        },
      ),
    );
    
    setState(() {
      activeEffects.add(effect);
    });
    
    _snatchController.forward().then((_) {
      setState(() {
        activeEffects.remove(effect);
      });
      _snatchController.reset();
    });
  }

  void _showScorePopup(GameItem item) {
    final effect = Positioned(
      left: item.x - 20,
      top: item.y - 60,
      child: AnimatedBuilder(
        animation: _snatchController,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(0, -(1.0 - _snatchOpacity.value) * 30),
            child: Opacity(
              opacity: _snatchOpacity.value,
              child: Text(
                '+1',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: item.snatchedBy == 'player1' ? player1.color : player2.color,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
    
    setState(() {
      activeEffects.add(effect);
    });
    
    Timer(const Duration(milliseconds: 800), () {
      setState(() {
        activeEffects.remove(effect);
      });
    });
  }

  void _endGame() {
    gameTimer?.cancel();
    itemSpawner?.cancel();
    
    setState(() {
      gameState = gameState.copyWith(
        phase: GamePhase.finished,
        gameEndTime: DateTime.now(),
      );
    });
    
    String winner = 'tie';
    if (player1.score > player2.score) {
      winner = 'player1';
      player1.recordGameResult(true);
      player2.recordGameResult(false);
    } else if (player2.score > player1.score) {
      winner = 'player2';
      player1.recordGameResult(false);
      player2.recordGameResult(true);
    } else {
      player1.recordGameResult(false);
      player2.recordGameResult(false);
    }
    
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          winner: winner,
          player1: player1,
          player2: player2,
          gameState: gameState,
        ),
      ),
    );
  }
}
