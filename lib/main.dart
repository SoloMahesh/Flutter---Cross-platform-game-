import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_game/game/garuda_game.dart';
import 'package:flutter_game/overlays/main_menu.dart';
import 'package:flutter_game/overlays/game_over.dart';
import 'package:flutter_game/overlays/settings_menu.dart';
import 'package:flutter_game/overlays/pause_menu.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const GarudaApp());
}

class GarudaApp extends StatelessWidget {
  const GarudaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Garuda: A Twilight Quest',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget<GarudaGame>.controlled(
        gameFactory: GarudaGame.new,
        overlayBuilderMap: {
          'MainMenu': (_, game) => MainMenu(game: game),
          'GameOver': (_, game) => GameOver(game: game),
          'Settings': (_, game) => SettingsMenu(game: game),
          'PauseMenu': (_, game) => PauseMenu(game: game),
        },
        initialActiveOverlays: const ['MainMenu'],
      ),
    );
  }
}
