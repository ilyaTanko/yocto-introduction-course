#!/bin/sh
set -eu

tag=${1:?Missing Raspberry Pi firmware release tag}
commit=${2:?Missing Raspberry Pi firmware commit}

cd "$(dirname "$0")/.."
dest=.deps/firmware
url=https://github.com/raspberrypi/firmware.git

if [ ! -e "$dest" ]; then
    git clone --config core.autocrlf=false --depth=1 --single-branch --branch "$tag" \
        "$url" "$dest"
fi

if [ ! -e "$dest/.git" ] || [ "$(git -C "$dest" rev-parse HEAD)" != "$commit" ]; then
    echo "Expected Raspberry Pi firmware $tag ($commit) in $dest. Check the directory before retrying." >&2
    exit 1
fi

for file in start4.elf fixup4.dat bcm2711-rpi-4-b.dtb overlays/disable-bt.dtbo; do
    if [ ! -s "$dest/boot/$file" ]; then
        echo "Missing or empty Raspberry Pi 4B firmware file: $dest/boot/$file" >&2
        exit 1
    fi
done

echo "Raspberry Pi firmware $tag is ready in $dest."
