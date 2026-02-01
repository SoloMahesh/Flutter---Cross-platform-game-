import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_game/game/configuration.dart';
import 'package:flutter_game/game/garuda_game.dart';

class Obstacle extends PositionComponent with HasGameRef<GarudaGame> {
  final bool isTop;
  
  Obstacle({required this.isTop, required Vector2 position, required Vector2 size}) 
      : super(position: position, size: size, anchor: Anchor.topLeft);

  @override
  Future<void> onLoad() async {
    add(RectangleHitbox());
    
    // Enhanced Visuals: Gradient Pillar
    final rect = Rect.fromLTWH(0, 0, size.x, size.y);
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [Config.obstacleColor, Config.obstacleColor.withBlue(80)],
      ).createShader(rect);

    add(RectangleComponent(
      size: size,
      paint: paint,
    ));
    
    // Add "Runes" - glowing details
    if (size.y > 40) {
      add(RectangleComponent(
        position: Vector2(size.x / 2 - 2, 20),
        size: Vector2(4, size.y - 40),
        paint: Paint()..color = Config.birdGlow.withOpacity(0.2),
      ));
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.x -= Config.groundScrollingSpeed * dt;

    if (position.x + size.x < 0) {
      removeFromParent();
    }
  }
}
