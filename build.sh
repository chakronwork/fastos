#!/usr/bin/env bash
set -e

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KERNEL_VER="6.6.21"
BUSYBOX_VER="1.36.1"

echo "===> 1. Building Kernel..."
if [ ! -d "linux-${KERNEL_VER}" ]; then
    wget https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-${KERNEL_VER}.tar.xz
    tar -xf linux-${KERNEL_VER}.tar.xz
    cd "linux-${KERNEL_VER}"
    make defconfig
    make -j$(nproc) bzImage
    cd "$BASE_DIR"
fi

echo "===> 2. Building BusyBox..."
if [ ! -d "busybox-${BUSYBOX_VER}" ]; then
    wget https://busybox.net/downloads/busybox-${BUSYBOX_VER}.tar.bz2
    tar -xf busybox-${BUSYBOX_VER}.tar.bz2
    cd "busybox-${BUSYBOX_VER}"
    make defconfig
    sed -i 's/# CONFIG_STATIC is not set/CONFIG_STATIC=y/' .config
    sed -i 's/CONFIG_TC=y/# CONFIG_TC is not set/' .config
    make -j$(nproc) install
    cd "$BASE_DIR"
fi

echo "===> 3. Assembling Root Filesystem..."
mkdir -p rootfs/dev rootfs/proc rootfs/sys rootfs/etc rootfs/bin
cp -av busybox-${BUSYBOX_VER}/_install/* rootfs/

if [ -f hello.c ]; then
    gcc -static hello.c -o rootfs/bin/hello
    chmod +x rootfs/bin/hello
fi

echo "===> 4. Packaging Initramfs..."
cd rootfs
find . -print0 | cpio --null -ov --format=newc 2>/dev/null | gzip -9 > "$BASE_DIR/initramfs.cpio.gz"
cd "$BASE_DIR"

echo "===> 5. Generating ISO..."
mkdir -p iso_root/boot/grub
cp "linux-${KERNEL_VER}/arch/x86/boot/bzImage" iso_root/boot/
cp initramfs.cpio.gz iso_root/boot/
grub-mkrescue -o fastos.iso iso_root/ 2>/dev/null

echo "===> FastOS build completed: fastos.iso is ready!"
