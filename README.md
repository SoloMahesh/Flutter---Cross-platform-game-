# 🦅 Garuda: A Twilight Quest

**A serene, production-ready 2D side-scrolling game built with Flutter and Flame.**

Explore a procedural twilight meadow, dodge ancient runes, and chase high scores in this cross-platform mobile and desktop game.

---

## 🌟 Features
- **Procedural Art**: Hand-coded gradients, starfields, fireflies, and parallax hills (beautiful out-of-the-box, no heavy assets required).
- **Physics**: Smooth gravity, impulse mechanics, and collision detection.
- **Persistence**: High scores and Audio Settings saved locally.
- **Audio System**: Background Music (BGM) and Sound Effects (SFX) management.
- **UI**: Polished Main Menu, Settings, Pause Menu, and Game Over screens.
- **Haptics**: Tactile feedback for jumping and collisions (mobile only).

---

## 🛠 Prerequisites

Before running the game, ensure you have the following installed:

1.  **Flutter SDK**: [Install Guide](https://docs.flutter.dev/get-started/install)
    *   Run `flutter doctor` to verify setup.
2.  **Git**: [Download Git](https://git-scm.com/downloads)
3.  **VS Code** or **Android Studio** (Recommended for editing).

---

## 🚀 How to Run (Choose Your Platform)

### 💻 1. Windows / macOS / Linux (Desktop)
Run the game natively on your computer.

1.  **Clone the Repo**:
    ```bash
    git clone <your-repo-url>
    cd flutter_game
    ```
2.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Run**:
    ```bash
    # For Windows
    flutter run -d windows

    # For macOS
    flutter run -d macos

    # For Linux
    flutter run -d linux
    ```

### 📱 2. Android (Via PC USB)
The standard way to develop for mobile.

1.  Enable **Developer Mode** & **USB Debugging** on your phone.
2.  Connect your phone to your PC via USB.
3.  Run:
    ```bash
    flutter run
    ```

### 🤖 3. Android (On-Device via Termux)
**Advanced Users Only:** If you are developing *inside* the phone using Termux and Proot-Distro (Ubuntu).

1.  **Launch Game**:
    ```bash
    ./scripts/launch_game.sh
    ```
    *(Requires an X11 server app like Termux:X11)*

2.  **Run Tests** (Headless):
    ```bash
    ./scripts/run_tests.sh
    ```

---

## 📦 Building for Release

Create production-ready files to share with users.

### Android APK
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Windows EXE
```bash
flutter build windows
# Output: build/windows/runner/Release/
```

### macOS App
```bash
flutter build macos
# Output: build/macos/Build/Products/Release/garuda_quest.app
```

---

## 🎨 Asset Customization
The game uses **procedural art** by default (code-drawn graphics). To use real assets:

1.  **Audio**: Place `.mp3` files in `assets/audio/`:
    *   `jump.mp3`, `score.mp3`, `crash.mp3`, `twilight_ambience.mp3`
2.  **Images**: Place sprites in `assets/images/`.
3.  **Update Code**:
    *   Modify `lib/utils/audio_manager.dart` to uncomment audio loading.
    *   Modify `lib/components/` classes to use `SpriteComponent` instead of `PositionComponent`.

---

## 🎮 Controls
*   **Tap / Click**: Fly upwards.
*   **Pause Button (||)**: Pause the game.
*   **Settings**: Toggle Music & SFX in the Main Menu.

---
*Created by Gemini Agent.*