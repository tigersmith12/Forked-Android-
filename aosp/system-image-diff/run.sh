#!/usr/bin/env bash
# Run the official AOSP system-image differ from any working directory.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec python3 "$HERE/system_image_diff.py" "$@"
