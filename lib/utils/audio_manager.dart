import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AudioManager {
  static final AudioManager _instance = AudioManager._internal();
  factory AudioManager() => _instance;
  AudioManager._internal();

  bool _sfxEnabled = true;
  bool _musicEnabled = true;

  bool get sfxEnabled => _sfxEnabled;
  bool get musicEnabled => _musicEnabled;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _sfxEnabled = prefs.getBool('sfx_enabled') ?? true;
    _musicEnabled = prefs.getBool('music_enabled') ?? true;

    if (!kIsWeb) {
      try {
        await FlameAudio.audioCache.loadAll([
          'jump.mp3', 
          'score.mp3', 
          'crash.mp3', 
          'twilight_ambience.mp3'
        ]);
      } catch (_) {}
    }
  }

  void toggleSfx() async {
    _sfxEnabled = !_sfxEnabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('sfx_enabled', _sfxEnabled);
  }

  void toggleMusic() async {
    _musicEnabled = !_musicEnabled;
    if (!_musicEnabled) {
      stopBgm();
    } else {
      startBgm();
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('music_enabled', _musicEnabled);
  }

  void playJump() {
    if (!_sfxEnabled) return;
    HapticFeedback.lightImpact();
    try { FlameAudio.play('jump.mp3'); } catch (_) {}
  }

  void playScore() {
    if (!_sfxEnabled) return;
    try { FlameAudio.play('score.mp3'); } catch (_) {}
  }

  void playCrash() {
    if (!_sfxEnabled) return;
    HapticFeedback.vibrate();
    try { FlameAudio.play('crash.mp3'); } catch (_) {}
  }

  void startBgm() {
    if (!_musicEnabled) return;
    try {
      FlameAudio.bgm.play('twilight_ambience.mp3', volume: 0.4);
    } catch (_) {}
  }

  void stopBgm() {
    try { FlameAudio.bgm.stop(); } catch (_) {}
  }
}
