#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
uboot=02-u-boot/build
firmware=.deps/firmware/boot
dest=02-u-boot/boot

mkdir -p "$dest/overlays"
cp 02-u-boot/config.txt \
    "$uboot/u-boot.bin" \
    "$firmware/bcm2711-rpi-4-b.dtb" \
    "$firmware/start4.elf" \
    "$firmware/fixup4.dat" \
    "$dest/"
cp "$firmware/overlays/disable-bt.dtbo" "$dest/overlays/"

echo "Raspberry Pi 4B boot files are ready in $dest/."
