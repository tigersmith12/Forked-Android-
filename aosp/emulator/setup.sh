#!/usr/bin/env bash
# Install Google's prebuilt Android Emulator and a system image.
# This is for a desktop Linux/macOS machine, not Termux on a phone.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SDK_ROOT="${ANDROID_HOME:-$(cd "$HERE/../android tools" && pwd)}"
SDKMANAGER="$SDK_ROOT/cmdline-tools/latest/bin/sdkmanager"
AVDMANAGER="$SDK_ROOT/cmdline-tools/latest/bin/avdmanager"
API_LEVEL="${ANDROID_API:-35}"
SYSTEM_IMAGE="${SYSTEM_IMAGE:-system-images;android-${API_LEVEL};google_apis;x86_64}"
AVD_NAME="${AVD_NAME:-android-tools}"

if [[ -n "${TERMUX_VERSION:-}" || -d /data/data/com.termux ]]; then
  echo "The official emulator and x86_64 system image do not run directly in Termux." >&2
  echo "Use this script on a desktop Linux/macOS machine instead." >&2
  exit 1
fi

if [[ ! -x "$SDKMANAGER" || ! -x "$AVDMANAGER" ]]; then
  echo "Android command-line tools were not found at: $SDK_ROOT" >&2
  echo "Run the main setup first: bash \"android tools/setup.sh\"" >&2
  exit 1
fi

if ! command -v java >/dev/null 2>&1; then
  echo "Java 17 or newer is required." >&2
  exit 1
fi

cat <<EOF
This installs the Android Emulator, Platform Tools, and $SYSTEM_IMAGE.
The download can be several GB and needs enough free disk space.
SDK location: $SDK_ROOT
EOF

if [[ "${1:-}" != "--yes" ]]; then
  read -r -p "Continue with the download? [y/N] " answer
  if [[ "$answer" != [yY]* ]]; then
    echo "Cancelled; nothing was downloaded."
    exit 0
  fi
fi

# Accept the SDK licenses and install the prebuilt packages.
yes | "$SDKMANAGER" --licenses || true
"$SDKMANAGER" "emulator" "platform-tools" "$SYSTEM_IMAGE"

# Create an AVD once; subsequent runs reuse it.
if [[ "${CREATE_AVD:-1}" == "1" ]]; then
  if ! "$AVDMANAGER" list avd | grep -Fq "Name: $AVD_NAME"; then
    echo no | "$AVDMANAGER" create avd --name "$AVD_NAME" --package "$SYSTEM_IMAGE"
  fi
fi

cat <<EOF

Installed. Start the virtual phone with:
  "$SDK_ROOT/emulator/emulator" -avd "$AVD_NAME"

To choose a different system image, set SYSTEM_IMAGE before running this script.
To list available images:
  "$SDKMANAGER" --list | grep 'system-images;'
EOF
