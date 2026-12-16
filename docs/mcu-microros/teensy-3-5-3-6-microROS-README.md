# Teensy 3.5/3.6 micro-ROS flavor

## Scope and status

- **Generator targets:** `teensy35` and `teensy36`
- **Toolchain:** `teensy35_toolchain.cmake` and the Teensy compile toolchain
- **Starting profile:** `colcon_lowmem.meta`
- **Generated archives:**
  - Teensy 3.5: `src/mk64fx512/fpv4-sp-d16-hard/libmicroros.a`
  - Teensy 3.6: `src/mk66fx1m0/fpv4-sp-d16-hard/libmicroros.a`
- **Upstream status:** Teensy 3.6 is listed as supported; Teensy 3.5 is listed
  as not tested.

When both targets are passed to the generator, the Teensy 3.6 branch reuses
the Teensy 3.5 archive. Treat that reuse as an upstream implementation detail
to verify, not proof of board-level compatibility.

## Flavor build steps

1. Pin the Teensyduino version and FQBNs. Apply or verify the upstream Teensy
   `platform.txt` patch for precompiled libraries.
2. Check out `micro_ros_arduino` v2.0.8-jazzy, copy `colcon_lowmem.meta` to
   `colcon.meta`, set the application RMW limits, and ensure both targets use
   the customized profile.
3. Request both targets so the generator creates both library directories:

   ```sh
   docker run --rm -v "$PWD:/project" \
     -e MICROROS_LIBRARY_FOLDER=extras \
     microros/micro_ros_static_library_builder:jazzy \
     -p teensy35 -p teensy36
   ```

4. Verify both archive paths, the associated headers, and each core's
   precompiled-library search path.
5. Compile an example for each FQBN. Treat Teensy 3.5 as unverified until its
   own compile and resource checks pass; then publish the tested versions.

## Upstream references

- [`library_generation.sh`](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
- [Teensy precompiled-library patch notes](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#patch-teensyduino)
- [Flavor backlog](../../to-do.md)
