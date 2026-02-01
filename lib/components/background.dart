import 'dart:ui' as ui;
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_game/game/configuration.dart';

class Background extends PositionComponent with HasGameRef {
  
  @override
  Future<void> onLoad() async {
    size = gameRef.size;
  }

  @override
  void render(Canvas canvas) {
    final rect = ui.Rect.fromLTWH(0, 0, size.x, size.y);
    final paint = Paint()
      ..shader = ui.Gradient.linear(
        ui.Offset(size.x / 2, 0),
        ui.Offset(size.x / 2, size.y),
        [Config.skyTop, Config.skyBottom],
      );
    canvas.drawRect(rect, paint);
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    this.size = size;
  }
}
