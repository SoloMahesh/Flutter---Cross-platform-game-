import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter_game/components/background.dart';
import 'package:flutter_game/components/bird.dart';
import 'package:flutter_game/components/obstacle_manager.dart';
import 'package:flutter_game/components/obstacle.dart';
import 'package:flutter_game/components/hud.dart';
import 'package:flutter_game/components/stars.dart';
import 'package:flutter_game/components/hills.dart';
import 'package:flutter_game/components/fireflies.dart';
import 'package:flutter_game/components/foreground_grass.dart';
import 'package:flutter_game/components/pause_button.dart';
import 'package:flutter_game/game/configuration.dart';
import 'package:flutter_game/utils/storage.dart';
import 'package:flutter_game/utils/audio_manager.dart';

class GarudaGame extends FlameGame with TapDetector, HasCollisionDetection {
  Bird? bird;
  late ObstacleManager obstacleManager;
  late Hud hud;
  int score = 0;
  int highScore = 0;
  bool isGameOver = false;
  bool isGamePlaying = false;

  @override
  Future<void> onLoad() async {
    // Init Audio
    await AudioManager().init();

    // Load high score
    highScore = await Storage.getHighScore();

    // Add Background Layers
    add(Background());
    add(Stars(count: 80));
    
    // Far Hills
    add(Hills(
      color: Config.hillBack,
      speedMultiplier: 0.2,
      heightVariation: 40,
    ));
    
    // Near Hills
    add(Hills(
      color: Config.hillFront,
      speedMultiplier: 0.5,
      heightVariation: 70,
    ));

    add(Fireflies());
    add(ForegroundGrass());
  }

  void startGame() {
    overlays.remove('MainMenu');
    overlays.remove('GameOver');
    
    // Reset state
    score = 0;
    isGameOver = false;
    isGamePlaying = true;
    
    // Start Audio
    AudioManager().startBgm();

    // Clear existing dynamic components if any
    children.whereType<Bird>().forEach((b) => b.removeFromParent());
    children.whereType<ObstacleManager>().forEach((m) => m.removeFromParent());
    children.whereType<Obstacle>().forEach((o) => o.removeFromParent());
    children.whereType<Hud>().forEach((h) => h.removeFromParent());
    children.whereType<PauseButton>().forEach((p) => p.removeFromParent());

    // Add components
    bird = Bird();
    obstacleManager = ObstacleManager();
    hud = Hud();
    
    add(bird!);
    add(obstacleManager);
    add(hud);
    add(PauseButton());
    
    resumeEngine();
  }

  void restartGame() {
    startGame();
  }

  void pauseGame() {
    if (isGameOver) return;
    pauseEngine();
    overlays.add('PauseMenu');
  }

  void resumeGame() {
    overlays.remove('PauseMenu');
    resumeEngine();
  }

  void quitToMenu() {
    overlays.remove('PauseMenu');
    overlays.remove('GameOver');
    
    // Clear game state
    children.whereType<Bird>().forEach((b) => b.removeFromParent());
    children.whereType<ObstacleManager>().forEach((m) => m.removeFromParent());
    children.whereType<Obstacle>().forEach((o) => o.removeFromParent());
    children.whereType<Hud>().forEach((h) => h.removeFromParent());
    children.whereType<PauseButton>().forEach((p) => p.removeFromParent());

    isGamePlaying = false;
    isGameOver = false;
    score = 0;
    
    resumeEngine(); // Engine needs to run for menu to work/render bg
    overlays.add('MainMenu');
  }

  void gameOver() {
    if (isGameOver) return;
    isGameOver = true;
    isGamePlaying = false;
    
    AudioManager().stopBgm();
    AudioManager().playCrash();

    // Save High Score
    if (score > highScore) {
      highScore = score;
      Storage.saveHighScore(score);
    }
    
    pauseEngine();
    overlays.add('GameOver');
  }

  @override
  void onTap() {
    if (isGameOver || !isGamePlaying) return;
    
    bird?.fly();
  }
}
