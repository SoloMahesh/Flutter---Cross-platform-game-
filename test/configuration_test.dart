import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_game/game/configuration.dart';

void main() {
  group('Garuda Configuration Tests', () {
    test('Physics constants are logical', () {
      expect(Config.gravity, greaterThan(0));
      expect(Config.jumpForce, lessThan(0)); // Jump should go UP (negative Y)
      expect(Config.birdSpeed, greaterThan(0));
    });

    test('Game dimensions are valid', () {
      expect(Config.pipeGap, greaterThan(Config.birdRadius * 2)); // Bird must fit in gap
      expect(Config.pipeWidth, greaterThan(0));
    });
  });
}
