import 'package:flutter/material.dart';

class Player {
  final String id;
  final String name;
  final Color color;
  int score;
  int totalGamesPlayed;
  int totalWins;
  List<String> recentSnatchedItems;
  DateTime? lastPlayTime;
  
  Player({
    required this.id,
    required this.name,
    required this.color,
    this.score = 0,
    this.totalGamesPlayed = 0,
    this.totalWins = 0,
    List<String>? recentSnatchedItems,
    this.lastPlayTime,
  }) : recentSnatchedItems = recentSnatchedItems ?? [];
  
  double get winRate => totalGamesPlayed > 0 ? totalWins / totalGamesPlayed : 0.0;
  
  void addSnatch(String itemName) {
    score++;
    recentSnatchedItems.add(itemName);
    if (recentSnatchedItems.length > 10) {
      recentSnatchedItems.removeAt(0);
    }
  }
  
  void resetScore() {
    score = 0;
    recentSnatchedItems.clear();
  }
  
  void recordGameResult(bool won) {
    totalGamesPlayed++;
    if (won) totalWins++;
    lastPlayTime = DateTime.now();
  }
}
