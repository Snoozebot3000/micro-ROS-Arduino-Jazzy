# Cortex-M4 micro-ROS flavor

## Scope and status

- **Generator target:** `cortex_m4`
- **Toolchain:** `cortex_m4_toolchain.cmake`
- **Upstream generator profile:** `colcon_lowmem.meta`
- **Generated archive:** `src/cortex-m4/libmicroros.a`
- **Board candidates:** Uno R4 WiFi/Minima, Wio Terminal, and STM32-E407.

The Uno R4 WiFi flavor has been built and its supplied sketch compiled in this
repository. Wio Terminal and STM32-E407 are community-contributed candidates;
they need separate core, FQBN, ABI, and transport validation. The upstream
board table's profile for some Cortex-M4 boards differs from the generator's
hard-coded `colcon_lowmem.meta` selection.

## Flavor build steps

1. Pin the exact board core and FQBN. Do not assume that two Cortex-M4 boards
   have identical floating-point ABI or Arduino precompiled-library layout.
2. Check out `micro_ros_arduino` v2.0.8-jazzy. Copy the chosen starting profile
   to `extras/library_generation/colcon.meta`, apply the required RMW limits,
   and ensure the `cortex_m4` generator branch uses this customized profile.
   The current Uno R4 project profile uses three subscriptions and zero
   services; other sketches may need different values.
3. Build:

   ```sh
   docker run --rm -v "$PWD:/project" \
     -e MICROROS_LIBRARY_FOLDER=extras \
     microros/micro_ros_static_library_builder:jazzy -p cortex_m4
   ```

4. Verify `src/cortex-m4/libmicroros.a` and headers. For each FQBN, compile a
   micro-ROS example and confirm Arduino CLI selects the matching
   architecture/compiler-flags directory. Add a symlink or copy only when
   that board's resolved flags require it.
5. Compile the actual project sketch and record flash/RAM use. Publish only
   the board variants that pass independently.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [Supported-board table](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#supported-boards)
- [Flavor backlog](../../to-do.md)
