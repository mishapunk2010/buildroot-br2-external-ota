#!/bin/bash

set -e
BOARD_DIR="$(dirname "$0")"

"$HOST_DIR/bin/mkimage" -A arm64 -O linux -T script -C none \
    -n "boot script" -d "$BOARD_DIR/boot.cmd" "$BINARIES_DIR/boot.scr"

support/scripts/genimage.sh -c "$BOARD_DIR/genimage.cfg"

