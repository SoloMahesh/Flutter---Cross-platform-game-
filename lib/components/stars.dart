import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_game/game/configuration.dart';

class Stars extends Component with HasGameRef {
  final int count;
  final List<Offset> _stars = [];
  final List<double> _opacities = [];
  final Random _random = Random();

  Stars({this.count = 50});

  @override
  Future<void> onLoad() async {
    for (int i = 0; i < count; i++) {
      _stars.add(Offset(
        _random.nextDouble() * gameRef.size.x,
        _random.nextDouble() * gameRef.size.y * 0.7, // Keep stars in top 70%
      ));
      _opacities.add(_random.nextDouble());
    }
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint()..color = Config.starColor;
    for (int i = 0; i < _stars.length; i++) {
      paint.color = Config.starColor.withOpacity(0.3 + 0.7 * _opacities[i]);
      canvas.drawCircle(_stars[i], _random.nextDouble() * 1.5, paint);
    }
  }

  @override
  void update(double dt) {
    // Twinkle effect
    for (int i = 0; i < _opacities.length; i++) {
      _opacities[i] += (_random.nextDouble() - 0.5) * 0.1;
      _opacities[i] = _opacities[i].clamp(0.2, 1.0);
    }
  }
}
