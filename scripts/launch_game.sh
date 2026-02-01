#!/bin/bash

# =============================================================================
# 🚀 GARUDA: LAUNCH SCRIPT (TERMUX/PROOT VERSION)
# =============================================================================
# This script is designed to run the game from Termux by invoking the 
# Flutter SDK installed inside the 'ubuntu' proot-distro container.
#
# USAGE:
#   ./scripts/launch_game.sh
#
# NOTE FOR OTHER DEVICES (PC/Mac):
#   If you are on a normal computer, do not use this script. 
#   Instead, simply run:
#     flutter run
# =============================================================================

echo "🌟 Preparing to fly..."

# Check if X11 display variable is set, default to :0 if not
TARGET_DISPLAY="${DISPLAY:-:0}"

echo "🔧 Target Display: $TARGET_DISPLAY"
echo "📂 Project Path: /data/data/com.termux/files/home/projects/flutter_game"

# Execute inside Ubuntu container
proot-distro login ubuntu -- bash -c "
    export DISPLAY=$TARGET_DISPLAY && \
    export PATH=/usr/bin:$PATH && \
    cd /data/data/com.termux/files/home/projects/flutter_game && \
    /root/flutter/bin/flutter run -d linux
"
