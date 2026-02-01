import 'dart:ui';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flutter/material.dart'; // For Paint, Colors
import 'package:flutter_game/game/configuration.dart';
import 'package:flutter_game/game/garuda_game.dart';
import 'package:flutter_game/utils/audio_manager.dart';

class Bird extends PositionComponent with CollisionCallbacks, HasGameRef<GarudaGame> {
  Bird() : super(position: Vector2(100, 300), size: Vector2.all(Config.birdRadius * 2), anchor: Anchor.center);

  double velocityY = 0;

  @override
  Future<void> onLoad() async {
    add(CircleHitbox());
    
    // Add a glowing effect visual
    // We use a custom painter or just a child component for the glow
    final glowPaint = Paint()
      ..color = Config.birdGlow
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    final corePaint = Paint()..color = Config.birdColor;

    // Glow layer
    add(CircleComponent(
      radius: Config.birdRadius + 5,
      paint: glowPaint,
      anchor: Anchor.center,
      position: size / 2,
    ));

    // Core layer
    add(CircleComponent(
      radius: Config.birdRadius,
      paint: corePaint,
      anchor: Anchor.center,
      position: size / 2,
    ));
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    // Apply Gravity
    velocityY += Config.gravity * dt;
    position.y += velocityY * dt;

    // Rotation based on velocity
    angle = (velocityY / 1000).clamp(-0.5, 0.5);

    // Ground/Ceiling check
    if (position.y < -50) { 
       position.y = -50;
       velocityY = 0;
    }
    
    if (position.y > gameRef.size.y + 50) {
      gameRef.gameOver();
    }
  }

  void fly() {
    velocityY = Config.jumpForce;
    AudioManager().playJump();
    // visual feedback?
    add(
      ScaleEffect.to(
        Vector2.all(1.2),
        EffectController(duration: 0.1, reverseDuration: 0.1),
      ),
    );
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    gameRef.gameOver();
  }
}
