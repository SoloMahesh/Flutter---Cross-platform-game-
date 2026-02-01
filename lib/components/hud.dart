import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_game/game/configuration.dart';
import 'package:flutter_game/game/garuda_game.dart';

class Hud extends PositionComponent with HasGameRef<GarudaGame> {
  late TextComponent scoreText;
  late SpriteComponent pauseButton;

  @override
  Future<void> onLoad() async {
    scoreText = TextComponent(
      text: '0',
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: Config.birdColor,
          shadows: [
            Shadow(blurRadius: 10, color: Config.birdGlow, offset: Offset(0, 0))
          ],
        ),
      ),
    );
    scoreText.position = Vector2(gameRef.size.x / 2, 50);
    scoreText.anchor = Anchor.topCenter;
    add(scoreText);

    // Pause Button (using a simple text/icon for now since we have no assets)
    // In a real app, this would be a SpriteButton
    final pauseText = TextComponent(
      text: 'II', // Pause symbol
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.white70,
        ),
      ),
    );
    pauseText.position = Vector2(40, 40);
    add(pauseText);
    
    // Make the area clickable by adding a transparent hit box if using Flame's input
    // But since Hud is a component, we need to handle taps. 
    // Ideally, we'd use a HudButtonComponent.
  }

  @override
  void update(double dt) {
    scoreText.text = '${gameRef.score}';
  }
}
