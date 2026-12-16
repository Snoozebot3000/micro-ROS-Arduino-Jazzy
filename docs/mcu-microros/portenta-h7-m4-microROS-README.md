# Arduino Portenta H7 M4 micro-ROS flavor

## Scope and status

- **Generator target:** `portenta-m4`
- **Toolchain:** `portenta-m4_toolchain.cmake`
- **Starting profile:** `colcon.meta`
- **Expected archive:** `src/cortex-m4/fpv4-sp-d16-softfp/libmicroros.a`
- **Status:** The target block is commented out in the pinned upstream
  `library_generation.sh`; it is not part of the default build.

The upstream board table documents the Portenta H7 M7 core, not this M4
target. Treat this flavor as a porting task, not as supported hardware.

## Steps required before this flavor can be built

1. Confirm that the selected Arduino Portenta core exposes a usable M4 FQBN
   and that sketches can link precompiled static libraries on that core.
2. Re-enable the `portenta-m4` block in a maintained generator patch. Pin the
   M4 compiler toolchain and confirm its hard/soft-float ABI matches the board
   core.
3. Copy `colcon.meta` to the active profile and set RMW limits appropriate to
   the application.
4. Build using
   `docker run --rm -v "$PWD:/project" -e MICROROS_LIBRARY_FOLDER=extras
   microros/micro_ros_static_library_builder:jazzy -p portenta-m4` after the
   generator block has been enabled.
5. Require the archive at
   `src/cortex-m4/fpv4-sp-d16-softfp/libmicroros.a`, verify its ELF/ARM ABI,
   and place it in the exact precompiled-library directory expected by the
   Portenta M4 FQBN.
6. Compile an example and a real Portenta H7 M4 sketch, measure resources,
   and keep the flavor unpublished until both pass.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [Supported-board table](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#supported-boards)
- [Flavor backlog](../../to-do.md)
