import 'package:flutter/material.dart';
import 'package:flutter_game/game/configuration.dart';
import 'package:flutter_game/game/garuda_game.dart';

class MainMenu extends StatelessWidget {
  final GarudaGame game;

  const MainMenu({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: Config.skyTop.withOpacity(0.85),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Config.birdColor, width: 2),
          boxShadow: const [
            BoxShadow(
              color: Config.birdGlow,
              blurRadius: 20,
              spreadRadius: 2,
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Garuda',
              style: TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: Config.birdColor,
                shadows: [
                  Shadow(blurRadius: 10, color: Config.birdColor, offset: Offset(0, 0))
                ],
              ),
            ),
            const Text(
              'A Twilight Quest',
              style: TextStyle(
                fontSize: 24,
                color: Colors.white70,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Tap to soar through the meadow',
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                game.startGame();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Config.birdColor,
                foregroundColor: Config.skyTop,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              child: const Text('Start Journey'),
            ),
            const SizedBox(height: 15),
            TextButton.icon(
              onPressed: () => game.overlays.add('Settings'),
              icon: const Icon(Icons.settings, color: Colors.white70),
              label: const Text('Settings', style: TextStyle(color: Colors.white70)),
            ),
          ],
        ),
      ),
    );
  }
}
