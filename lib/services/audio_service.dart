import 'package:flutter/foundation.dart';

class AudioService extends ChangeNotifier {
  bool _soundEnabled = true;
  bool _musicEnabled = true;
  
  bool get soundEnabled => _soundEnabled;
  bool get musicEnabled => _musicEnabled;
  
  void toggleSound(bool enabled) {
    _soundEnabled = enabled;
    notifyListeners();
  }
  
  void toggleMusic(bool enabled) {
    _musicEnabled = enabled;
    notifyListeners();
  }
  
  void playTapSound() {
    if (_soundEnabled) {
      // Implementation for tap sound
      debugPrint('Playing tap sound');
    }
  }
  
  void playSnatchSound() {
    if (_soundEnabled) {
      // Implementation for snatch sound
      debugPrint('Playing snatch sound');
    }
  }
  
  void playWinSound() {
    if (_soundEnabled) {
      // Implementation for win sound
      debugPrint('Playing win sound');
    }
  }
}
