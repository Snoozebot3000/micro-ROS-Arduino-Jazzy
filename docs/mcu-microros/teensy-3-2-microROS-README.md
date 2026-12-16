# Teensy 3.1/3.2 micro-ROS flavor

## Scope and status

- **Generator target:** `teensy32`
- **Toolchain:** `teensy32_toolchain.cmake`
- **Starting profile:** `colcon_lowmem.meta`
- **Generated archive:** `src/mk20dx256/libmicroros.a`
- **Boards:** Teensy 3.1/3.2, listed as supported upstream.

Teensyduino support files must be patched for precompiled libraries according
to the upstream instructions.

## Flavor build steps

1. Pin the Teensyduino release and Teensy 3.1/3.2 FQBN. Apply or verify the
   upstream `platform_teensy.txt` precompiled-library patch.
2. Check out `micro_ros_arduino` v2.0.8-jazzy. Copy
   `colcon_lowmem.meta` to the active `colcon.meta`, set application-specific
   RMW limits, and ensure the `teensy32` branch uses it.
3. Build:

   ```sh
   docker run --rm -v "$PWD:/project" \
     -e MICROROS_LIBRARY_FOLDER=extras \
     microros/micro_ros_static_library_builder:jazzy -p teensy32
   ```

4. Verify `src/mk20dx256/libmicroros.a`, headers, and the matching Teensy
   precompiled-library search path.
5. Compile an upstream example and a Teensy 3.2 sketch; verify flash/RAM
   budgets and serial transport before publishing.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [Teensy precompiled-library patch notes](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#patch-teensyduino)
- [Flavor backlog](../../to-do.md)
