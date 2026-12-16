# [Board or MCU family] micro-ROS flavor

> **Template:** Replace every `[placeholder]` with verified information.
> Remove guidance that does not apply, but keep the support status and
> validation results clear. Do not describe a board as supported based only
> on its CPU family or an upstream community contribution.

## Scope and status

- **Board(s) covered:** [Exact board model and variant]
- **Upstream micro-ROS status:** [Supported / Not tested / Community contributed / Not listed]
- **micro-ROS Arduino release:** [`v[VERSION]-[ROS_DISTRO]`](https://github.com/micro-ROS/micro_ros_arduino/releases)
- **Generator target(s):** [`[TARGET]`]
- **Toolchain file(s):** [`[TOOLCHAIN_FILE]`]
- **Starting build profile:** [`[PROFILE.meta]`]
- **Generated archive path(s):** [`[PATH_TO_LIBMICROROS_A]`]
- **Arduino board package and version:** [`[PACKAGE@VERSION]`]
- **Fully qualified board name (FQBN):** [`[VENDOR:ARCH:BOARD[:OPTIONS]]`]
- **Flavor image tag:** `[flavor-name-VERSION]` (planned / locally tested / released)

[Explain exactly what this runbook covers and list any boards that are only
candidates, not validated targets.]

### Known differences or blockers

[Record upstream documentation disagreements, disabled generator targets,
required board-package patches, unsupported transports, memory concerns, or
other known blockers. Write "None known" only after checking.]

## Requirements before building

1. Select the exact board model, Arduino core package/version, and FQBN.
   Record whether each is officially supported, untested, or community
   contributed upstream.
2. Confirm that the generator target and builder toolchain match this board.
   CPU family alone is not enough: check the instruction set, CPU/FPU options,
   floating-point ABI, and compiler version.
3. Check how the selected Arduino core finds precompiled libraries. Apply a
   board-platform patch only when required by the upstream instructions, and
   record the patch version and source.
4. Choose a starting profile based on the board's RAM and application needs.
   Set and document the required RMW limits and transport. Do not reuse the
   Uno R4 profile without verifying that it fits this board and application.
5. Check the upstream generator to confirm that `[TARGET]` actually uses the
   selected profile. If it hard-codes another profile or the target is
   disabled, document and maintain the required patch; do not assume copying
   a file to `colcon.meta` changes the generator's behavior.

## Build the micro-ROS library

Replace the release, profile, and target below with the values verified above.
If multiple targets are required, add each target explicitly and confirm
whether upstream builds separate archives or reuses one.

```sh
git clone --depth 1 --branch v[VERSION]-[ROS_DISTRO] \
  https://github.com/micro-ROS/micro_ros_arduino.git
cd micro_ros_arduino

# Copy the selected profile into the location and filename the generator uses.
cp extras/library_generation/[PROFILE.meta] \
  extras/library_generation/colcon.meta

# Build the selected target with the matching ROS distribution builder.
docker run --rm -v "$PWD:/project" \
  -e MICROROS_LIBRARY_FOLDER=extras \
  microros/micro_ros_static_library_builder:[ROS_DISTRO] \
  -p [TARGET]
```

Apply any documented generator patch before the build. Include the patch as a
maintained, reviewable change in the flavor image; do not rely on manual
changes that are missing from the Docker build.

## Verify the library and board

1. Confirm that the expected archive exists at `[ARCHIVE_PATH]`, is non-empty,
   and is accompanied by the required headers and Arduino library metadata.
2. Inspect the archive and compiler output to confirm their CPU/FPU and
   floating-point ABI match the selected board core.
3. Compile a micro-ROS example for the exact FQBN. Confirm Arduino CLI finds
   the archive in the compiler-flags-specific precompiled-library directory.
   Add a copy or link only when the compiler output proves it is needed, and
   explain why that path is correct.
4. Compile a representative project sketch for every board/FQBN included in
   this flavor. Record the command and results.
5. Record flash and RAM use. Check that the selected RMW limits leave enough
   room for the application.
6. Test the board with the intended transport and micro-ROS agent. A
   successful compile alone does not establish upload, connection, or
   runtime support.

| Board / FQBN | Board core version | Example compile | Project sketch compile | Flash / RAM | Hardware and transport test |
|---|---|---|---|---|---|
| [Board and exact FQBN] | [Version] | [Pass/fail and command] | [Pass/fail and sketch] | [Usage] | [Not run / result] |

## Image contents and release status

- **Installed board package(s):** [Package names and pinned versions]
- **Included micro-ROS archive(s):** [Target and archive paths]
- **Additional packages, patches, or libraries:** [List versions and reasons]
- **Local image build:** [Not built / pass with command and date]
- **Representative board tests:** [Not run / summary]
- **Release decision:** [Blocked / ready for review / published]
- **Version and image tag:** [Use a new immutable flavor/version tag]

Keep the image limited to the board toolchain and compatible micro-ROS
library or libraries this flavor needs. Do not install unrelated board cores
as a substitute for matching and testing their micro-ROS libraries. Publish
only after the archive, example compile, project sketch, and required
hardware checks above pass. Verify the published tag and digest in GHCR.

## Upstream references

- [This release's supported-board table](https://github.com/micro-ROS/micro_ros_arduino/blob/v[VERSION]-[ROS_DISTRO]/README.md#supported-boards)
- [This release's library generator](https://github.com/micro-ROS/micro_ros_arduino/blob/v[VERSION]-[ROS_DISTRO]/extras/library_generation/library_generation.sh)
- [This release's library-generation profiles](https://github.com/micro-ROS/micro_ros_arduino/tree/v[VERSION]-[ROS_DISTRO]/extras/library_generation)
- **Board package and patch instructions:** [Add the relevant link before using this template.]
- [micro-ROS memory configuration guide](https://micro.ros.org/docs/tutorials/advanced/microxrcedds_rmw_configuration/)
- [Flavor backlog](../../to-do.md)
