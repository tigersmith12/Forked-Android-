#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if ! command -v perl >/dev/null 2>&1; then
  echo "Perl is required. In Termux run: pkg install perl" >&2
  exit 1
fi
exec perl "$HERE/checkpatch.pl" "$@"
