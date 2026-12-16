# ESP32 micro-ROS flavor

## Scope and status

- **Generator target:** `esp32`
- **Toolchain:** `esp32_toolchain.cmake`
- **Starting profile:** `colcon.meta`
- **Generated archive:** `src/esp32/libmicroros.a`
- **Board:** ESP32 Dev Module is listed as supported upstream. The upstream
  table references the Espressif Arduino core v2.0.2.

Use the matching Xtensa ESP32 toolchain/core. Do not assume that ESP32-S2,
ESP32-S3, or RISC-V ESP32-C3/C6 variants can use this archive.

## Flavor build steps

1. Choose and pin the ESP32 Board Manager package, version, and exact FQBN.
   Verify it matches the generator's Xtensa compiler and archive ABI.
2. Check out `micro_ros_arduino` v2.0.8-jazzy. Use `colcon.meta` as the
   starting profile, set application RMW limits, and ensure the `esp32`
   generator branch consumes it.
3. Build:

   ```sh
   docker run --rm -v "$PWD:/project" \
     -e MICROROS_LIBRARY_FOLDER=extras \
     microros/micro_ros_static_library_builder:jazzy -p esp32
   ```

4. Verify `src/esp32/libmicroros.a`, headers, Xtensa ABI, and Arduino CLI's
   precompiled-library directory.
5. Include the Python/serial dependencies required by the selected ESP32
   core; upstream notes `python-is-python3` and `pyserial` for ESP32 compile
   failures.
6. Compile an upstream micro-ROS example and a project sketch for the exact
   FQBN. Record flash/RAM use and publish only after both pass.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [Supported-board table and ESP32 note](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#supported-boards)
- [Flavor backlog](../../to-do.md)
