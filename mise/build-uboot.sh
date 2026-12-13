#!/bin/sh
set -eu

cd "$(dirname "$0")/../.deps/u-boot"
make O=build rpi_arm64_defconfig
make O=build -j"$(nproc)"
