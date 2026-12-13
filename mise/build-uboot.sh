#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
build="$PWD/02-u-boot/build"
make -C .deps/u-boot O="$build" rpi_arm64_defconfig
make -C .deps/u-boot O="$build" -j"$(nproc)"
