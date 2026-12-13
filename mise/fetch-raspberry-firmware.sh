#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
dest=.deps/firmware
url=https://github.com/raspberrypi/firmware.git

if [ ! -e "$dest" ]; then
    git clone --config core.autocrlf=false --depth=1 --single-branch --branch master \
        "$url" "$dest"
fi

if [ ! -e "$dest/.git" ] || [ "$(git -C "$dest" remote get-url origin)" != "$url" ] ||
    [ "$(git -C "$dest" branch --show-current)" != master ]; then
    echo "Expected the Raspberry Pi firmware master branch in $dest. Check the directory before retrying." >&2
    exit 1
fi

for file in start4.elf fixup4.dat overlays/disable-bt.dtbo; do
    if [ ! -s "$dest/boot/$file" ]; then
        echo "Missing or empty Raspberry Pi 4B firmware file: $dest/boot/$file" >&2
        exit 1
    fi
done

echo "Raspberry Pi firmware $(git -C "$dest" rev-parse --short HEAD) is ready in $dest."
