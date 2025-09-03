import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static final StorageService instance = StorageService._internal();
  StorageService._internal();
  
  late SharedPreferences _prefs;
  
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
  
  Future<void> saveHighScore(int score) async {
    final currentHigh = _prefs.getInt('high_score') ?? 0;
    if (score > currentHigh) {
      await _prefs.setInt('high_score', score);
    }
  }
  
  int getHighScore() {
    return _prefs.getInt('high_score') ?? 0;
  }
  
  Future<void> saveGamesPlayed(int count) async {
    await _prefs.setInt('games_played', count);
  }
  
  int getGamesPlayed() {
    return _prefs.getInt('games_played') ?? 0;
  }
}
