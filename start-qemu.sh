#!/usr/bin/env bash

set -e

exec qemu-system-aarch64 \
    -M virt -cpu cortex-a53 -smp 4 -m 1024 \
    -nographic \
    -bios ../buildroot/output/images/u-boot.bin \
    -drive file=../buildroot/output/images/disk.img,format=raw,if=virtio \
    -nic user,model=virtio-net-pci,hostfwd=tcp::2222-:22
