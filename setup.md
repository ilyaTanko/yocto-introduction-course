# Course setup

mise, bash, and git are needed.

```bash
mise trust
mise setup
```

To fetch one dependency, run the corresponding command instead of `mise setup`.

```bash
mise fetch:bootlin
mise fetch:uboot
mise fetch:raspberry-firmware
```

The firmware task makes a shallow clone of the Raspberry Pi `master` branch in `.deps/firmware/`.
Later runs reuse the checkout without updating it.

To configure and build U-Boot for the Raspberry Pi 4B, run this command from the repository root.

```bash
mise build:uboot
```

Each run applies `rpi_arm64_defconfig` and writes the build files to `.deps/u-boot/build/`.
