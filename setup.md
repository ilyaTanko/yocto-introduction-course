# Course setup

mise, bash and git are needed.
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

To configure and build U-Boot for the Raspberry Pi 4B, run this command from the repository root.

```bash
mise build:uboot
```

Each run applies `rpi_arm64_defconfig` and writes the build files to `02-u-boot/build/`.

To prepare the Raspberry Pi 4B boot files, run this command from the repository root.

```bash
mise prepare:boot
```

## Remove dependencies

`mise cleanup` deletes the entire `.deps/` directory, including local changes.
It keeps the build outputs and boot files in `02-u-boot/`.
Run `mise setup` to restore all dependencies.
