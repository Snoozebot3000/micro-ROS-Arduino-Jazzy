# Portenta H7 M7 micro-ROS flavor

## Scope and status

- **Generator target:** `portenta-m7`
- **Toolchain:** `portenta-m7_toolchain.cmake`
- **Starting profile:** `colcon.meta`
- **Generated archive:** `src/cortex-m7/fpv5-d16-softfp/libmicroros.a`
- **Board:** Arduino Portenta H7 M7 core is listed as supported upstream.
- **Candidates:** Arduino Giga R1 and Opta are community-contributed in the
  upstream board table; they require independent core/FQBN/ABI checks.

Giga R1 and Opta use distinct Arduino core packages. Do not promise that the
Portenta archive is compatible with them until the compiler flags and final
link are verified for each board.

## Flavor build steps

1. Select the board(s), pin each board-core package and version, and record
   each FQBN. Keep Giga R1 and Opta as separate candidate validations.
2. Check out `micro_ros_arduino` v2.0.8-jazzy. Use `colcon.meta` as the
   starting profile, set application-specific RMW limits, and confirm the
   `portenta-m7` generator branch reads the selected profile.
3. Build:

   ```sh
   docker run --rm -v "$PWD:/project" \
     -e MICROROS_LIBRARY_FOLDER=extras \
     microros/micro_ros_static_library_builder:jazzy -p portenta-m7
   ```

4. Verify `src/cortex-m7/fpv5-d16-softfp/libmicroros.a`, headers, ABI, and
   each selected core's expected precompiled-library directory.
5. Compile examples for Portenta H7 M7 and separately for any Giga/Opta
   candidate. Record memory use and publish only validated variants.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [Supported-board table](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#supported-boards)
- [Flavor backlog](../../to-do.md)
