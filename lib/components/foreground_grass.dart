import 'dart:ui';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_game/game/configuration.dart';

class ForegroundGrass extends PositionComponent with HasGameRef {
  double _scrollOffset = 0;
  late Path _grassPath;

  @override
  Future<void> onLoad() async {
    size = Vector2(gameRef.size.x, 60);
    position = Vector2(0, gameRef.size.y - 40);
    _generateGrass();
  }

  void _generateGrass() {
    _grassPath = Path();
    for (double i = 0; i < gameRef.size.x + 100; i += 15) {
      _grassPath.moveTo(i, 40);
      _grassPath.quadraticBezierTo(i + 5, 10, i + 10, 40);
    }
  }

  @override
  void update(double dt) {
    _scrollOffset -= Config.groundScrollingSpeed * 1.5 * dt;
    if (_scrollOffset <= -30) _scrollOffset += 30;
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint()
      ..color = const Color(0xFF080C1A) // Even darker than hills
      ..style = PaintingStyle.fill;

    canvas.save();
    canvas.translate(_scrollOffset, 0);
    canvas.drawPath(_grassPath, paint);
    canvas.restore();
  }
}
