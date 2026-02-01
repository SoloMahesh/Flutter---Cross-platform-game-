import 'package:flutter/material.dart';
import 'package:flutter_game/game/configuration.dart';
import 'package:flutter_game/game/garuda_game.dart';
import 'package:flutter_game/utils/audio_manager.dart';

class SettingsMenu extends StatefulWidget {
  final GarudaGame game;
  const SettingsMenu({super.key, required this.game});

  @override
  State<SettingsMenu> createState() => _SettingsMenuState();
}

class _SettingsMenuState extends State<SettingsMenu> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Config.skyTop.withOpacity(0.95),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Config.birdColor, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Settings',
              style: TextStyle(fontSize: 32, color: Config.birdColor, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            SwitchListTile(
              title: const Text('Music', style: TextStyle(color: Colors.white)),
              value: AudioManager().musicEnabled,
              activeColor: Config.birdColor,
              onChanged: (v) {
                setState(() => AudioManager().toggleMusic());
              },
            ),
            SwitchListTile(
              title: const Text('Sound Effects', style: TextStyle(color: Colors.white)),
              value: AudioManager().sfxEnabled,
              activeColor: Config.birdColor,
              onChanged: (v) {
                setState(() => AudioManager().toggleSfx());
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => widget.game.overlays.remove('Settings'),
              style: ElevatedButton.styleFrom(backgroundColor: Config.birdColor),
              child: const Text('Back', style: TextStyle(color: Config.skyTop)),
            ),
          ],
        ),
      ),
    );
  }
}
