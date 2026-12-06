#!/bin/sh
set -eu
ROOT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
found=0
for iso in "$ROOT_DIR"/*.iso; do
    [ -f "$iso" ] || continue
    found=1
    echo "Found: $iso"
    sha256sum "$iso"
done
if [ "$found" -eq 0 ]; then
    echo "No ISO found. Run the build first." >&2
    exit 1
fi
