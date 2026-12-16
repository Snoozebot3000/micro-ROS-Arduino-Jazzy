# ESP32-S3 micro-ROS flavor

## Scope and status

- **Generator target:** `esp32s3`
- **Toolchain:** `esp32_toolchain.cmake`
- **Starting profile:** `colcon.meta`
- **Generated archive:** `src/esp32s3/libmicroros.a`
- **Status:** The generator has an opt-in `esp32s3` branch, but the
  v2.0.8-jazzy supported-board table does not list an ESP32-S3 board.

Treat this as a candidate port until a specific board/core combination has
been built and tested. The ESP32 target's archive is not a substitute.

## Steps required before publishing

1. Select an ESP32-S3 board, Board Manager index/package, version, and exact
   FQBN. Confirm the selected core uses the Xtensa ESP32-S3 ABI expected by
   the builder; do not map RISC-V C3/C6 targets to this flavor.
2. Check out `micro_ros_arduino` v2.0.8-jazzy. Use `colcon.meta` as the
   starting profile, set application RMW limits, and verify that the
   `esp32s3` generator branch consumes it.
3. Build:

   ```sh
   docker run --rm -v "$PWD:/project" \
     -e MICROROS_LIBRARY_FOLDER=extras \
     microros/micro_ros_static_library_builder:jazzy -p esp32s3
   ```

4. Require `src/esp32s3/libmicroros.a` and headers. Inspect the selected core's
   compiler flags and create the correct Arduino CLI precompiled-library
   directory.
5. Compile the upstream example and a sketch for the exact FQBN, confirm
   transport and flash/RAM use, then publish an immutable tag.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [Upstream supported-board table](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#supported-boards)
- [Flavor backlog](../../to-do.md)
