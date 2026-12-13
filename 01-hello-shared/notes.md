# Toolchain

This task requires the [Bootlin AArch64 toolchain](../setup.md).

# Build

From the repository root, build the executable and the library.

```sh
cd hello-shared
make
make inspect
```

`make inspect` shows the architecture of both files and the dynamic section of `build/hello`.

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

   ```bash
   {
       printf 'CROSS_COMPILE=%s\n' "$CROSS_COMPILE"
       "${CROSS_COMPILE}gcc" --version &&
       make clean &&
       make
   } 2>&1 | tee build.log
   build_status=${PIPESTATUS[0]}
   printf 'Build exit status: %d\n' "$build_status" | tee -a build.log
   if [ "$build_status" -eq 0 ]; then
       mv build.log build/build.log
   fi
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
   ```
