# 🦅 Garuda: A Twilight Quest (PC/Mac/Linux Guide)

This guide explains how to run the game on your computer after pulling the code from Git.

## 🛠 Prerequisites

1.  **Flutter SDK**: [Install Flutter](https://docs.flutter.dev/get-started/install) for your OS (Windows, macOS, or Linux).
2.  **Git**: [Install Git](https://git-scm.com/downloads).
3.  **VS Code** (Optional): Recommended editor with Flutter extension.

---

## 🚀 How to Run

### 1. Clone & Setup
Open your terminal (Command Prompt, PowerShell, or Terminal) and run:

```bash
# Clone your private repo (replace URL with yours)
git clone <your-repo-url>
cd flutter_game

# Install dependencies
flutter pub get
```

### 2. Run on Desktop (Windows/Mac/Linux)
To play the game natively on your computer screen:

**Windows:**
```bash
flutter run -d windows
```

**macOS:**
```bash
flutter run -d macos
```

**Linux:**
```bash
flutter run -d linux
```

### 3. Run on Android Phone (USB)
1.  Enable **Developer Mode** & **USB Debugging** on your Android phone.
2.  Connect phone to PC via USB.
3.  Run:
    ```bash
    flutter run
    ```

---

## 📦 Building for Release (Production)

To create a shareable file (EXE, APP, or APK):

**Android APK:**
```bash
flutter build apk --release
# File: build/app/outputs/flutter-apk/app-release.apk
```

**Windows EXE:**
```bash
flutter build windows
# File: build/windows/runner/Release/
```

**macOS App:**
```bash
flutter build macos
# File: build/macos/Build/Products/Release/garuda_quest.app
```

---

## 🎨 Adding Assets
If you want to replace the procedural art with real images:
1.  Put images in `assets/images/`.
2.  Put audio in `assets/audio/`.
3.  Edit `pubspec.yaml` to include the folders.
4.  Update the code in `lib/components/` to load sprites.

---
*Created by Gemini Agent.*
