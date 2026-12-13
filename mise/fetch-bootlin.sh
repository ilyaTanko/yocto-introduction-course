#!/bin/sh
set -eu

name=${1:?Missing Bootlin toolchain name}
sha256=${2:?Missing Bootlin SHA-256 checksum}

cd "$(dirname "$0")/.."
mkdir -p .deps/bootlin
cd .deps/bootlin

if [ ! -d "$name" ]; then
    tmp=$(mktemp -d .bootlin.XXXXXXXX)
    trap 'rm -rf "$tmp"' EXIT
    wget -nv -O "$tmp/$name.tar.xz" "https://toolchains.bootlin.com/downloads/releases/toolchains/aarch64/tarballs/$name.tar.xz"
    printf '%s  %s\n' "$sha256" "$tmp/$name.tar.xz" | sha256sum -c -
    tar -xJf "$tmp/$name.tar.xz" -C "$tmp"
    mv "$tmp/$name" .
fi

"$name/relocate-sdk.sh"
"$name/bin/aarch64-linux-gcc" --version
