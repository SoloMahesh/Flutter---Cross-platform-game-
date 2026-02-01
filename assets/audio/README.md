# Audio Assets

Place your audio files in this directory (`assets/audio/`).

## Required Files:
1. `jump.mp3` - Sound played when the bird flaps/jumps.
2. `score.mp3` - Sound played when passing an obstacle.
3. `crash.mp3` - Sound played on game over collision.
4. `twilight_ambience.mp3` - Background music loop.

## Setup:
After adding these files:
1. Open `lib/utils/audio_manager.dart`.
2. Uncomment the `FlameAudio` lines inside `playJump`, `playScore`, `playCrash`, `startBgm`, and `init`.
3. Run `flutter run`.
