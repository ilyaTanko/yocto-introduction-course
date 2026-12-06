# Toolchain

Bootlin toolchain is installed in `/opt/bootlin/aarch64--glibc--stable-2024.05-1`.
`/etc/profile.d/bootlin.sh` adds its `bin` directory to `PATH`:

```sh
export PATH="/opt/bootlin/aarch64--glibc--stable-2024.05-1/bin:$PATH"
```

When a login shell starts, `/etc/profile` loads the scripts in `/etc/profile.d/`.
Then  `make` can find `aarch64-linux-gcc` without another export.

# Build
   ```sh
   make
   ```


# Run on Raspberry Pi

1. From `hello-shared/build` copy both files to the Raspberry Pi home directory:

   ```sh
   scp hello ilya@raspberrypi.local:~/
   scp libmessage.so ilya@raspberrypi.local:~/
   ```

2. Connect to the Raspberry Pi:

   ```sh
   ssh ilya@raspberrypi.local
   ```

3. On the Raspberry Pi, run the program from your home directory:

   ```sh
   ./hello
   ```


`hello` needs `libmessage.so` at runtime.
Makefile sets the runtime library search path to `$ORIGIN` (the directory with the executable), so both need to be in the same directory. If you If only `hello` is copied, the loader can't find `libmessage.so`, and the program doesn't run..

# Generate build output and inspection files

Run these commands from `hello-shared`.

1. Clean and save the new build output:

   ```sh
   make clean && make > build/build.log 2>&1
   ```

2. Create the directories for the inspection files:

   ```sh
   mkdir -p file_info readelf-info
   ```

3. Save the file info output:

   ```sh
   file build/hello > file_info/hello_file_info.txt
   file build/libmessage.so > file_info/libmessage_file_info.txt
   ```

4. Save the ELF symbol info:

   ```sh
   aarch64-linux-readelf -d build/hello | grep NEEDED > readelf-info/hello_needed_info.txt
   aarch64-linux-readelf -l build/hello > readelf-info/hello_loaded_info.txt
   aarch64-linux-readelf -l build/libmessage.so > readelf-info/libmessage_loaded_info.txt
   aarch64-linux-readelf -s build/hello | grep -E "print_message" > readelf-info/hello_print_message_info.txt
