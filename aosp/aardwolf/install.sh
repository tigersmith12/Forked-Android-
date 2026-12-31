#!/usr/bin/env bash
# Install the official AOSP Aardwolf test APK on a connected Android device.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APK="$HERE/aardwolf_dummy_app.apk"
EXPECTED_SHA256="e3abcea70e1005da8591377963feaf49d4de2e2ce7948cd61a3f65f8809d07c7"

if [[ -n "${ADB:-}" ]]; then
  ADB_BIN="$ADB"
elif command -v adb >/dev/null 2>&1; then
  ADB_BIN="$(command -v adb)"
elif [[ -n "${ANDROID_HOME:-}" && -x "$ANDROID_HOME/platform-tools/adb" ]]; then
  ADB_BIN="$ANDROID_HOME/platform-tools/adb"
else
  echo "adb was not found. Set ANDROID_HOME or ADB to the adb executable." >&2
  exit 1
fi

if command -v sha256sum >/dev/null 2>&1; then
  ACTUAL_SHA256="$(sha256sum "$APK" | awk '{print $1}')"
elif command -v shasum >/dev/null 2>&1; then
  ACTUAL_SHA256="$(shasum -a 256 "$APK" | awk '{print $1}')"
else
  echo "sha256sum or shasum is required to verify the APK." >&2
  exit 1
fi

if [[ "$ACTUAL_SHA256" != "$EXPECTED_SHA256" ]]; then
  echo "APK hash mismatch; refusing to install it." >&2
  exit 1
fi

ADB_CMD=("$ADB_BIN")
if [[ -n "${ADB_SERIAL:-}" ]]; then
  ADB_CMD+=(-s "$ADB_SERIAL")
fi

cat <<EOF
This installs the official AOSP Aardwolf test app (com.example.android.aardwolf).
It is a minimal test toy, not a production app. Android 10 (API 29) or newer is required.
EOF

if [[ "${1:-}" != "--yes" ]]; then
  read -r -p "Install on the connected device? [y/N] " answer
  if [[ "$answer" != [yY]* ]]; then
    echo "Cancelled; nothing was installed."
    exit 0
  fi
fi

"${ADB_CMD[@]}" devices
"${ADB_CMD[@]}" install -r "$APK"
