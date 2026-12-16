# OpenCR Cortex-M7 micro-ROS flavor

## Scope and status

- **Generator target:** `opencr1`
- **Toolchain:** `opencr_toolchain.cmake`
- **Starting profile:** `colcon.meta`
- **Generated archive:** `src/cortex-m7/fpv5-sp-d16-softfp/libmicroros.a`
- **Board:** ROBOTIS OpenCR, listed as supported by upstream.
- **Arduino/OpenCR core minimum in upstream table:** 1.4.16.

OpenCR is a board-specific toolchain target; do not substitute the generic
Cortex-M7, Portenta, Kakute, or Teensy 4 archive.

## Flavor build steps

1. Pin the OpenCR board package/toolchain version and record its FQBN and
   transport settings.
2. Check out `micro_ros_arduino` v2.0.8-jazzy. Use `colcon.meta` as the
   starting profile, customize RMW limits for the application, and confirm
   the `opencr1` branch consumes that file.
3. Build:

   ```sh
   docker run --rm -v "$PWD:/project" \
     -e MICROROS_LIBRARY_FOLDER=extras \
     microros/micro_ros_static_library_builder:jazzy -p opencr1
   ```

4. Verify the archive at
   `src/cortex-m7/fpv5-sp-d16-softfp/libmicroros.a` and preserve the matching
   precompiled-library directory in the final image.
5. Install the matching OpenCR board support, compile an upstream example and
   an OpenCR sketch, and validate resource use and serial transport.
6. Publish an immutable OpenCR-specific tag only after compile verification.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [Supported-board table](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#supported-boards)
- [Flavor backlog](../../to-do.md)
