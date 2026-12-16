# Kakute F7 M7 micro-ROS flavor

## Scope and status

- **Generator target:** `kakutef7-m7`
- **Toolchain:** `kakutef7-m7_toolchain.cmake`
- **Starting profile:** `colcon.meta`
- **Generated archive:** `src/cortex-m7/fpv5-sp-d16-hardfp/libmicroros.a`
- **Board:** Kakute F7, listed as a community-contributed board upstream.

This is a board-specific Cortex-M7 hard-float build. Do not substitute the
Portenta, OpenCR, or Teensy 4 archive.

## Flavor build steps

1. Pin the Kakute F7 Arduino-compatible core, version, and FQBN. Confirm the
   board's compiler flags match the generator output ABI.
2. Check out `micro_ros_arduino` v2.0.8-jazzy. Use `colcon.meta` as a starting
   profile, set application RMW limits, and ensure the `kakutef7-m7` branch
   consumes it.
3. Build:

   ```sh
   docker run --rm -v "$PWD:/project" \
     -e MICROROS_LIBRARY_FOLDER=extras \
     microros/micro_ros_static_library_builder:jazzy -p kakutef7-m7
   ```

4. Verify the archive at
   `src/cortex-m7/fpv5-sp-d16-hardfp/libmicroros.a`, headers, and the final
   Arduino CLI precompiled-library search path.
5. Compile an upstream example and a Kakute F7 sketch. Check memory use,
   transport, and link map before publishing.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [Supported-board table](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#supported-boards)
- [Flavor backlog](../../to-do.md)
