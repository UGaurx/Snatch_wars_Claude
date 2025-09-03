enum GamePhase {
  waiting,
  countdown,
  playing,
  finished,
  paused,
}

class GameState {
  final GamePhase phase;
  final int timeRemaining;
  final List<String> gameEvents;
  final DateTime? gameStartTime;
  final DateTime? gameEndTime;
  final String? winner;
  final bool isPaused;
  
  const GameState({
    this.phase = GamePhase.waiting,
    this.timeRemaining = 60,
    this.gameEvents = const [],
    this.gameStartTime,
    this.gameEndTime,
    this.winner,
    this.isPaused = false,
  });
  
  GameState copyWith({
    GamePhase? phase,
    int? timeRemaining,
    List<String>? gameEvents,
    DateTime? gameStartTime,
    DateTime? gameEndTime,
    String? winner,
    bool? isPaused,
  }) {
    return GameState(
      phase: phase ?? this.phase,
      timeRemaining: timeRemaining ?? this.timeRemaining,
      gameEvents: gameEvents ?? this.gameEvents,
      gameStartTime: gameStartTime ?? this.gameStartTime,
      gameEndTime: gameEndTime ?? this.gameEndTime,
      winner: winner ?? this.winner,
      isPaused: isPaused ?? this.isPaused,
    );
  }
  
  bool get isActive => phase == GamePhase.playing && !isPaused;
  bool get isGameOver => phase == GamePhase.finished;
}
