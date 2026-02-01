import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter_game/components/obstacle.dart';
import 'package:flutter_game/game/configuration.dart';
import 'package:flutter_game/game/garuda_game.dart';
import 'package:flutter_game/utils/audio_manager.dart';

class ObstacleManager extends TimerComponent with HasGameRef<GarudaGame> {
  final Random _random = Random();

  ObstacleManager() : super(period: 2.5, repeat: true);

  @override
  void onTick() {
    if (gameRef.buildContext == null) return;
    
    // Determine gap position
    final double gameHeight = gameRef.size.y;
    final double minHeight = 100.0;
    final double availableHeight = gameHeight - Config.pipeGap - (minHeight * 2);
    
    final double gapY = minHeight + _random.nextDouble() * availableHeight;

    // Top Obstacle
    gameRef.add(Obstacle(
      isTop: true,
      position: Vector2(gameRef.size.x, 0),
      size: Vector2(Config.pipeWidth, gapY),
    ));

    // Bottom Obstacle
    gameRef.add(Obstacle(
      isTop: false,
      position: Vector2(gameRef.size.x, gapY + Config.pipeGap),
      size: Vector2(Config.pipeWidth, gameHeight - (gapY + Config.pipeGap)),
    ));
    
    gameRef.score += 1; 
    AudioManager().playScore();
  }
}
