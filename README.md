# Garuda: A Twilight Quest

A serene, production-ready 2D side-scrolling game built with Flutter and Flame.

## 🌟 Features
- **Procedural Art**: Hand-coded gradients, starfields, and parallax hills (no heavy assets required).
- **Physics**: Smooth gravity and impulse mechanics.
- **Persistence**: High scores and Settings saved locally.
- **Audio System**: BGM and SFX management with toggle settings.
- **UI**: Main Menu, Settings, Pause Menu, and Game Over screens.
- **Haptics**: Tactile feedback for jumping and collisions.

## 🚀 Getting Started

1. **Install Flutter**: Ensure you have Flutter SDK installed (`flutter doctor`).
2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```
3. **Run the Game**:
   ```bash
   flutter run
   ```

## 🎨 Assets (Optional)
The game works 100% procedurally out of the box. To add custom assets:
1. Place images in `assets/images/`.
2. Place audio in `assets/audio/`.
   - `jump.mp3`
   - `score.mp3`
   - `crash.mp3`
   - `twilight_ambience.mp3`
3. Uncomment the loading logic in `lib/utils/audio_manager.dart`.

## 📱 Controls
- **Tap Screen**: Fly upwards.
- **Tap '||' Button**: Pause game.
- **Settings**: Toggle Music/SFX from Main Menu.

## 🛠 Tech Stack
- **Engine**: [Flame](https://flame-engine.org/)
- **State**: Native Flutter Overlays + Flame Game Loop
- **Storage**: Shared Preferences
- **Audio**: Flame Audio

Created by Gemini Agent.
