import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/player.dart';
import '../models/game_state.dart';
import '../models/game_item.dart';

class GameService extends ChangeNotifier {
  GameState _gameState = const GameState();
  List<GameItem> _gameItems = [];
  Player? _player1;
  Player? _player2;
  
  GameState get gameState => _gameState;
  List<GameItem> get gameItems => _gameItems;
  Player? get player1 => _player1;
  Player? get player2 => _player2;
  
  void initializePlayers() {
    _player1 = Player(
      id: 'player1',
      name: 'YELLOW',
      color: const Color(0xFFFFD700),
    );
    
    _player2 = Player(
      id: 'player2',
      name: 'RED', 
      color: const Color(0xFFFF4444),
    );
    
    notifyListeners();
  }
  
  void updateGameState(GameState newState) {
    _gameState = newState;
    notifyListeners();
  }
  
  void updateGameItems(List<GameItem> items) {
    _gameItems = items;
    notifyListeners();
  }
  
  void resetGame() {
    _player1?.resetScore();
    _player2?.resetScore();
    _gameItems.clear();
    _gameState = const GameState();
    notifyListeners();
  }
}
