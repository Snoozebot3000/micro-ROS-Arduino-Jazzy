# Cortex-M3 micro-ROS flavor

## Scope and status

- **Generator target:** `cortex_m3`
- **Toolchain:** `cortex_m3_toolchain.cmake`
- **Generator profile:** `colcon_lowmem.meta`
- **Generated archive:** `src/cortex-m3/libmicroros.a`
- **Board:** Arduino Due is listed as a community-contributed board.

There is an upstream configuration discrepancy to resolve before release: the
board table associates the Due with `colcon_verylowmem.meta`, while the
`cortex_m3` branch in `library_generation.sh` passes `colcon_lowmem.meta`.
Test both the intended configuration and memory use; do not silently assume
they are interchangeable.

## Flavor build steps

1. Pin the Arduino SAM core version and the Due FQBN used by the build. Follow
   the upstream SAM platform patch instructions for precompiled libraries,
   or verify that the selected core version no longer needs that patch.
2. Check out `micro_ros_arduino` v2.0.8-jazzy. Copy the chosen low-memory
   profile to `extras/library_generation/colcon.meta`, set the required RMW
   entity limits, and modify the generator invocation so it actually reads
   that file.
3. Build with the upstream builder:

   ```sh
   docker run --rm -v "$PWD:/project" \
     -e MICROROS_LIBRARY_FOLDER=extras \
     microros/micro_ros_static_library_builder:jazzy -p cortex_m3
   ```

4. Verify `src/cortex-m3/libmicroros.a`, headers, compiler ABI, and the
   precompiled-library path expected by Arduino CLI for the Due.
5. Build an example and a Due sketch, record flash/RAM use, and confirm the
   USB serial transport works before publishing a versioned flavor tag.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [SAM precompiled-library patch notes](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#patch-sam)
- [Flavor backlog](../../to-do.md)
