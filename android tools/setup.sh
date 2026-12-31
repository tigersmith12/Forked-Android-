#!/usr/bin/env bash
# Downloads and sets up Google's official Android SDK command-line tools
# into the folder containing this script.
set -euo pipefail

SDK_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TMP_ZIP="$SDK_ROOT/cmdline-tools.zip"

# On Termux (Android), install the dependencies via pkg first.
if [ -n "${TERMUX_VERSION:-}" ]; then
  echo "Termux detected — installing curl, unzip, openjdk-17, android-tools..."
  pkg install -y curl unzip openjdk-17 android-tools
fi

case "$(uname -s)" in
  Linux)  ZIP_NAME="commandlinetools-linux_latest.zip" ;;
  Darwin)
    case "$(uname -m)" in
      arm64) ZIP_NAME="commandlinetools-mac_arm64_latest.zip" ;;
      *)     ZIP_NAME="commandlinetools-mac_x86_64_latest.zip" ;;
    esac ;;
  *) echo "Unsupported OS. See README.md for Windows/manual instructions." >&2; exit 1 ;;
esac

URL="https://dl.google.com/android/repository/$ZIP_NAME"
echo "Downloading $URL"
curl -fL "$URL" -o "$TMP_ZIP"

mkdir -p "$SDK_ROOT/cmdline-tools"
rm -rf "$SDK_ROOT/cmdline-tools/latest"
unzip -q "$TMP_ZIP" -d "$SDK_ROOT/cmdline-tools"
mv "$SDK_ROOT/cmdline-tools/cmdline-tools" "$SDK_ROOT/cmdline-tools/latest"
rm -f "$TMP_ZIP"

SDKMANAGER="$SDK_ROOT/cmdline-tools/latest/bin/sdkmanager"
echo "Installing platform-tools (adb, fastboot)..."
"$SDKMANAGER" "platform-tools" || true
echo "Accepting SDK licenses..."
"$SDKMANAGER" --licenses || true

# Google's platform-tools binaries are x86-64; on Termux use its ARM builds instead.
if [ -n "${TERMUX_VERSION:-}" ] && [ -x "$PREFIX/bin/adb" ]; then
  echo "Replacing x86-64 adb/fastboot with Termux's ARM-compatible builds..."
  cp -f "$PREFIX/bin/adb" "$PREFIX/bin/fastboot" "$SDK_ROOT/platform-tools/"
fi

echo
echo "Done! To use the tools from any terminal, add this to your shell config:"
case "${SHELL:-}" in
  *fish*)
    echo
    echo "  # fish (~/.config/fish/config.fish)"
    echo "  set -gx ANDROID_HOME \"$SDK_ROOT\""
    echo "  fish_add_path --append \"\$ANDROID_HOME/cmdline-tools/latest/bin\" \"\$ANDROID_HOME/platform-tools\""
    ;;
  *)
    echo
    echo "  # bash/zsh (~/.bashrc or ~/.zshrc)"
    echo "  export ANDROID_HOME=\"$SDK_ROOT\""
    echo "  export PATH=\"\$ANDROID_HOME/cmdline-tools/latest/bin:\$ANDROID_HOME/platform-tools:\$PATH\""
    ;;
esac
echo
echo "Check with: adb version"
