#!/usr/bin/env bash
# Cold start timing for Sface: stop the app, start it, and save a screenshot about
# every second for 30 s. Each file name carries the milliseconds since launch.
# Usage: bash scripts/sface/coldstart.sh <android|ios> <out dir> [run number]
set -uo pipefail
PLATFORM=$1; OUT=$2; RUN=${3:-1}; DIR="$OUT/coldstart-$RUN"; mkdir -p "$DIR"
# The Sface app ids are fixed: no environment variable is needed.
if [ "$PLATFORM" = android ]; then APP_ID=xyz.kiorobo.sface; else APP_ID=xyz.pprk.sface; fi
now() { python3 -c 'import time; print(int(time.time()*1000))'; }
if [ "$PLATFORM" = android ]; then
  adb shell am force-stop "$APP_ID"; sleep 1
  T0=$(now); adb shell monkey -p "$APP_ID" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
  while :; do T=$(( $(now) - T0 )); [ "$T" -gt 30000 ] && break
    adb exec-out screencap -p > "$DIR/$(printf '%05d' "$T")ms.png"; sleep 0.7; done
else
  : "${UDID:?UDID missing}"
  xcrun simctl terminate "$UDID" "$APP_ID" >/dev/null 2>&1 || true; sleep 1
  T0=$(now); xcrun simctl launch "$UDID" "$APP_ID" >/dev/null
  while :; do T=$(( $(now) - T0 )); [ "$T" -gt 30000 ] && break
    xcrun simctl io "$UDID" screenshot "$DIR/$(printf '%05d' "$T")ms.png" >/dev/null 2>&1; sleep 0.7; done
fi
ls "$DIR"
echo "Look at these screenshots in order. The file name is milliseconds since launch."
