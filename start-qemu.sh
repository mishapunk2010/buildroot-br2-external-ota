#!/usr/bin/env bash

set -e

IMG="${1:-../buildroot/output/images/Image}"
FW="$(dirname "$(readlink -f "$(which qemu-system-aarch64)")")/../share/qemu"

[ -f vars.fd ] || { cp "$FW/edk2-arm-vars.fd" vars.fd; chmod u+w vars.fd; }

exec qemu-system-aarch64 \
    -M virt -accel tcg -cpu cortex-a53 -smp 4 -m 1024 \
    -nographic \
    -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
    -drive if=pflash,format=raw,file=vars.fd \
    -drive file="$IMG",format=raw,if=virtio \
    -nic user,model=virtio-net-pci,hostfwd=tcp::2222-:22
