import 'package:flutter/foundation.dart';
import 'package:audioplayers/audioplayers.dart';

class AudioManager {
  bool _muted = false;
  double _volume = 0.5;

  bool get muted => _muted;
  double get volume => _volume;
  
  void setMuted(bool value) {
    _muted = value;
    _audioPlayer.setVolume(_muted ? 0.0 : _volume);
    _sfxPlayer.setVolume(_muted ? 0.0 : _volume);
  }
  
  void setVolume(double value) {
    _volume = value.clamp(0.0, 1.0);
    if (!_muted) {
      _audioPlayer.setVolume(_volume);
      _sfxPlayer.setVolume(_volume);
    }
  }
  
  static final AudioManager _instance = AudioManager._internal();
  factory AudioManager() => _instance;

  AudioManager._internal();

  // Background music player (used by MainMenuScreen)
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  // Dedicated Sound Effects player (avoids the loop bug!)
  final AudioPlayer _sfxPlayer = AudioPlayer();

  // Public getter for audioPlayer (for background music control)
  AudioPlayer get audioPlayer => _audioPlayer;

  // Stop all audio
  Future<void> stopAll() async {
    try {
      await _audioPlayer.stop();
      await _sfxPlayer.stop();
    } catch (e) {
      debugPrint('Error stopping audio: $e');
    }
  }

  // Initialize audio player
  Future<void> initialize() async {
    await _audioPlayer.setVolume(0.5); // Default volume
    await _sfxPlayer.setVolume(0.5);
    
    // Explicitly ensure the SFX player NEVER loops
    await _sfxPlayer.setReleaseMode(ReleaseMode.stop); 
  }

  // Play correct sort sound
  Future<void> playCorrectSort() async {
    if (_muted) return;
    try {
      await _sfxPlayer.play(AssetSource('audio/correct_sort.mp3'), volume: _volume);
    } catch (e) {
      debugPrint('Error playing correct sort sound: $e');
    }
  }

  // Play wrong sort sound
  Future<void> playWrongSort() async {
    if (_muted) return;
    try {
      await _sfxPlayer.play(AssetSource('audio/wrong_sort.mp3'), volume: _volume);
    } catch (e) {
      debugPrint('Error playing wrong sort sound: $e');
    }
  }

  // Play level complete sound
  Future<void> playLevelComplete() async {
    if (_muted) return;
    try {
      await _sfxPlayer.play(AssetSource('audio/level_complete.mp3'), volume: _volume);
    } catch (e) {
      debugPrint('Error playing level complete sound: $e');
    }
  }

  // Play game over sound
  Future<void> playGameOver() async {
    if (_muted) return;
    try {
      await _sfxPlayer.play(AssetSource('audio/game_over.mp3'), volume: _volume);
    } catch (e) {
      debugPrint('Error playing game over sound: $e');
    }
  }

  // Play UI click sound
  Future<void> playUIClick() async {
    if (_muted) return;
    try {
      await _sfxPlayer.play(AssetSource('audio/ui_click.mp3'), volume: _volume);
    } catch (e) {
      debugPrint('Error playing UI click sound: $e');
    }
  }

  // Play spawn sound
  Future<void> playSpawnSound() async {
    if (_muted) return;
    try {
      await _sfxPlayer.play(AssetSource('audio/spawn_sound.mp3'), volume: _volume);
    } catch (e) {
      debugPrint('Error playing spawn sound: $e');
    }
  }

  // Dispose audio player
  void dispose() {
    _audioPlayer.dispose();
    _sfxPlayer.dispose();
  }
}