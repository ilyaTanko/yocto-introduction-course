#!/bin/sh
set -eu

tag=${1:?Missing U-Boot release tag}
commit=${2:?Missing U-Boot commit}

cd "$(dirname "$0")/.."
dest=.deps/u-boot

if [ ! -e "$dest" ]; then
    # Keep Linux line endings even if the host enables automatic CRLF conversion.
    git clone --config core.autocrlf=false --depth=1 --branch "$tag" \
        https://source.denx.de/u-boot/u-boot.git "$dest"
fi

if [ ! -e "$dest/.git" ] || [ "$(git -C "$dest" rev-parse HEAD)" != "$commit" ]; then
    echo "Expected U-Boot $tag ($commit) in $dest. Check the directory before retrying." >&2
    exit 1
fi

echo "U-Boot $tag is ready in $dest."
