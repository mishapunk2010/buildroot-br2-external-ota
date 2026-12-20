#!/bin/bash

set -e
BOARD_DIR="$(dirname "$0")"

cp "$BOARD_DIR/grub.cfg" "$BINARIES_DIR/efi-part/EFI/BOOT/grub.cfg"

rm -f "$BINARIES_DIR/grubenv"
GE="$HOST_DIR/bin/grub-editenv"
"$GE" "$BINARIES_DIR/grubenv" create
"$GE" "$BINARIES_DIR/grubenv" set ORDER="A B" A_OK=1 B_OK=1 A_TRY=0 B_TRY=0

support/scripts/genimage.sh -c "$BOARD_DIR/genimage.cfg"
