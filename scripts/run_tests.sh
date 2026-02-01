#!/bin/bash

# =============================================================================
# 🧪 GARUDA: TEST SCRIPT (TERMUX/PROOT VERSION)
# =============================================================================
# Runs unit tests to verify physics calculations and game logic.
#
# USAGE:
#   ./scripts/run_tests.sh
#
# NOTE FOR OTHER DEVICES (PC/Mac):
#   On a PC, simply run:
#     flutter test
# =============================================================================

echo "🦅 Verifying Garuda Physics & Logic..."

# Execute inside Ubuntu container
proot-distro login ubuntu -- bash -c "
    export PATH=/usr/bin:$PATH && \
    cd /data/data/com.termux/files/home/projects/flutter_game && \
    /root/flutter/bin/flutter test
"
