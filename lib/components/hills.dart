import 'dart:ui';
import 'package:flame/components.dart';
import 'package:flutter_game/game/configuration.dart';

class Hills extends PositionComponent with HasGameRef {
  final Color color;
  final double speedMultiplier;
  final double heightVariation;
  late Path _path;
  double _scrollOffset = 0;

  Hills({
    required this.color,
    required this.speedMultiplier,
    this.heightVariation = 50,
  });

  @override
  Future<void> onLoad() async {
    size = gameRef.size;
    _generatePath();
  }

  void _generatePath() {
    _path = Path();
    final double midY = size.y * 0.8;
    _path.moveTo(0, midY);
    
    // Create simple rolling hills using quadratic bezier
    for (double i = 0; i <= size.x + 200; i += 100) {
      _path.quadraticBezierTo(
        i + 50, midY - heightVariation,
        i + 100, midY,
      );
    }
    _path.lineTo(size.x + 200, size.y);
    _path.lineTo(0, size.y);
    _path.close();
  }

  @override
  void update(double dt) {
    _scrollOffset -= Config.groundScrollingSpeed * speedMultiplier * dt;
    if (_scrollOffset <= -100) {
      _scrollOffset += 100;
    }
  }

  @override
  void render(Canvas canvas) {
    canvas.save();
    canvas.translate(_scrollOffset, 0);
    canvas.drawPath(_path, Paint()..color = color);
    // Draw a second copy for seamless looping
    canvas.translate(100, 0);
    canvas.drawPath(_path, Paint()..color = color);
    canvas.restore();
  }
}
