class GameConstants {
  static const int gameDuration = 60; // seconds
  static const int maxItems = 12;
  static const int itemSpawnInterval = 2; // seconds
  static const double itemSize = 50.0;
  static const double gameAreaSize = 280.0;
  
  // Animation Durations
  static const int handAnimationDuration = 300; // milliseconds
  static const int itemSnatchDuration = 200;
  static const int confettiDuration = 2000;
  
  // Game Mechanics
  static const int pointsPerSnatch = 1;
  static const double tapRadius = 25.0;
}

class GameStrings {
  static const String appName = 'Snatch Wars';
  static const String startGame = 'Play now';
  static const String playAgain = 'Play Again';
  static const String mainMenu = 'Main Menu';
  static const String gameOver = 'Game Over';
  static const String player1Name = 'YELLOW';
  static const String player2Name = 'RED';
  static const String howToPlay = 'HOW TO PLAY';
  static const String tapToSnatch = 'Tap the hand to snatch';
  static const String earnPoints = 'Earn 1 point every time\nyou snatch an item';
}
