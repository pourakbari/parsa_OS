#!/bin/sh
set -eu

ROOT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
cd "$ROOT_DIR"

if ! command -v lb >/dev/null 2>&1; then
    echo "live-build is not installed. Install it with: sudo apt install live-build" >&2
    exit 1
fi

if [ "$(id -u)" -ne 0 ]; then
    echo "Run on a disposable Debian build host with sudo:" >&2
    echo "  sudo ./scripts/build-iso.sh" >&2
    exit 1
fi

chmod +x auto/config auto/build auto/clean
lb config
lb build

echo "Build finished. Check the repository root for the generated ISO."
