ext4load virtio 0:2 ${kernel_addr_r} /boot/Image
setenv bootargs root=/dev/vda2 rootwait console=ttyAMA0
booti ${kernel_addr_r} - ${fdtcontroladdr}

