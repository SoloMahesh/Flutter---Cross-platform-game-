import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/particles.dart';
import 'package:flutter/material.dart';

class Fireflies extends Component with HasGameRef {
  final Random _random = Random();
  double _timer = 0;

  @override
  void update(double dt) {
    _timer += dt;
    if (_timer > 0.5) {
      _timer = 0;
      _spawnFirefly();
    }
  }

  void _spawnFirefly() {
    final position = Vector2(
      _random.nextDouble() * gameRef.size.x,
      _random.nextDouble() * gameRef.size.y,
    );

    gameRef.add(
      ParticleSystemComponent(
        particle: Particle.generate(
          count: 1,
          lifespan: 3 + _random.nextDouble() * 2,
          generator: (i) => AcceleratedParticle(
            position: position,
            speed: Vector2(
              (_random.nextDouble() - 0.5) * 20,
              (_random.nextDouble() - 0.5) * 20,
            ),
            child: CircleParticle(
              radius: 1.5,
              paint: Paint()..color = Colors.yellow.withOpacity(0.6),
            ),
          ),
        ),
      ),
    );
  }
}
