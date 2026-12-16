# Cortex-M0+ micro-ROS flavor

## Scope and status

- **Generator target:** `cortex_m0`
- **Toolchain:** `cortex_m0_toolchain.cmake`
- **Starting profile:** `colcon_verylowmem.meta`
- **Generated archive:** `src/cortex-m0plus/libmicroros.a`
- **Boards:** Nano RP2040 Connect is listed as supported. Arduino Zero, Raspberry Pi Pico, Seeed XIAO SAMD21, and XIAO RP2040 are community-contributed candidates; validate them separately.

The generator builds one Cortex-M0+ archive. That does not prove that every
board core uses compatible compiler flags, transport support, or memory.

## Flavor build steps

1. Select the board(s) for this image and record each Arduino core package,
   version, and exact FQBN. Keep boards sharing this flavor only after their
   archive ABI and transport have been verified.
2. Check out `micro_ros_arduino` tag `v2.0.8-jazzy`. Copy
   `extras/library_generation/colcon_verylowmem.meta` to `colcon.meta` and
   apply the flavor's required RMW limits. Confirm the `cortex_m0` branch of
   `library_generation.sh` consumes that customized file.
3. Generate the archive:

   ```sh
   docker run --rm -v "$PWD:/project" \
     -e MICROROS_LIBRARY_FOLDER=extras \
     microros/micro_ros_static_library_builder:jazzy -p cortex_m0
   ```

4. Require the archive and headers under `src/`; arrange the archive in the
   exact precompiled-library directory selected by the chosen core's compiler
   flags. Do not copy the Cortex-M4 alias from the Uno R4 image.
5. Add only the selected board core(s) to the flavor image. Compile the
   upstream publisher example and one representative sketch per FQBN; check
   the final flash/RAM report.
6. Publish an immutable flavor/version tag only after all selected boards
   pass compilation.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [Supported-board table](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#supported-boards)
- [Flavor backlog](../../to-do.md)
