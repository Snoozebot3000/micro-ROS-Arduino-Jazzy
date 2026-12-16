# Teensy 4.x micro-ROS flavor

## Scope and status

- **Generator target:** `teensy4`
- **Toolchain:** `teensy4_toolchain.cmake`
- **Starting profile:** `colcon.meta`
- **Generated archive:** `src/imxrt1062/fpv5-d16-hard/libmicroros.a`
- **Upstream status:** Teensy 4.1 is listed as supported; Teensy 4.0 is listed
  as not tested.

Teensyduino support files must be patched for precompiled libraries according
to the upstream instructions.

## Flavor build steps

1. Pin Teensyduino and each Teensy board FQBN. Apply or verify the upstream
   `platform_teensy.txt` precompiled-library patch.
2. Check out `micro_ros_arduino` v2.0.8-jazzy. Copy `colcon.meta` to the active
   profile, apply the chosen RMW limits, and ensure the `teensy4` generator
   branch reads it.
3. Build:

   ```sh
   docker run --rm -v "$PWD:/project" \
     -e MICROROS_LIBRARY_FOLDER=extras \
     microros/micro_ros_static_library_builder:jazzy -p teensy4
   ```

4. Verify `src/imxrt1062/fpv5-d16-hard/libmicroros.a` and headers. Confirm
   Arduino CLI searches the matching board/compiler-flags path.
5. Compile examples separately for Teensy 4.0 and 4.1. Do not mark Teensy 4.0
   supported until it passes its own compile and resource checks.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [Teensy precompiled-library patch notes](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#patch-teensyduino)
- [Flavor backlog](../../to-do.md)
