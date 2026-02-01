import 'package:flutter/material.dart';
import 'package:flutter_game/game/configuration.dart';
import 'package:flutter_game/game/garuda_game.dart';

class GameOver extends StatelessWidget {
  final GarudaGame game;

  const GameOver({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.redAccent.withOpacity(0.5), width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Journey Ends',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Distance: ${game.score}',
              style: const TextStyle(
                fontSize: 24,
                color: Config.birdColor,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Best: ${game.highScore}',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white54,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                game.restartGame();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}
