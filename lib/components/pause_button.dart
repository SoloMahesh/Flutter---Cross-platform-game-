import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'package:flutter_game/game/garuda_game.dart';

class PauseButton extends PositionComponent with TapCallbacks, HasGameRef<GarudaGame> {
  @override
  Future<void> onLoad() async {
    position = Vector2(30, 50);
    size = Vector2(50, 50);
    
    // Visual
    add(TextComponent(
      text: '||',
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 40,
          color: Colors.white70,
          fontWeight: FontWeight.bold,
        ),
      ),
    ));
  }

  @override
  void onTapDown(TapDownEvent event) {
    gameRef.pauseGame();
  }
}
