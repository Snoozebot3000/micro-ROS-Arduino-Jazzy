# MCU + micro-ROS image flavors

This catalog is scoped to the targets in
[`micro_ros_arduino` v2.0.8-jazzy's library generator](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
and the board families in the
[micro-ROS for Arduino supported boards list](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#supported-boards).
That list includes supported, untested, and community-contributed boards;
being listed upstream does not mean this repository has an image for a board.
See the [board reference](./boards.md) for a dated comparison across releases.
Each image flavor will pair a board core with a compatible micro-ROS library;
installing many board cores alone does not provide micro-ROS support for them.

The target-specific runbooks are in [`docs/mcu-microros/`](./docs/mcu-microros/).
Each runbook records the upstream generator target, starting profile, archive
layout, board candidates, and steps needed before publishing a flavor.
Use the [board-flavor runbook template](./docs/mcu-microros/BOARD_TEMPLATE-microROS-README.md)
when documenting a new target.

## Current versioned flavor

The current image is the Uno R4 / Cortex-M4 flavor:

| Image tag | Profile contents | Status |
|---|---|---|
| `uno-r4-microros-0.1.0` | Renesas Uno core and the tested Cortex-M4 micro-ROS library | Built and locally validated |

All other MCU-specific flavors below are unbuilt placeholders at version
`0.0.1`. Do not publish those tags until the runbook's toolchain, ABI, and
sketch checks are complete.

## Shared image work

- [x] Build and locally compile the Uno R4 WiFi / Cortex-M4 flavor with the
  project profile (`RMW_UXRCE_MAX_SUBSCRIPTIONS=3`,
  `RMW_UXRCE_MAX_SERVICES=0`).
- [x] Add the Cortex-M4 compiler-flags archive path required by Arduino CLI.
- [x] Keep images flavor-specific; do not build a universal all-cores image
  without matching micro-ROS libraries for each MCU.
- [ ] For each flavor, pin its Arduino board-core package and version, install
  any required board-manager index or platform patch, and record its FQBN.
- [ ] Ensure each `colcon.meta` choice matches the target's RAM budget and
  required ROS entities; do not copy the Uno R4 limits blindly.
- [ ] Verify the archive's CPU/FPU ABI and Arduino CLI precompiled-library
  directory for every supported FQBN.
- [ ] Compile one upstream example and one representative project sketch per
  flavor; record flash and RAM use.
- [ ] Publish immutable, flavor-specific GHCR tags only after those checks pass.

## Upstream micro-ROS generator flavors

| Flavor | Generator target(s) | MCU / board families to validate | Starting profile | Planned image tag | Runbook |
|---|---|---|---|---|---|
| Cortex-M0+ | `cortex_m0` | Nano RP2040 Connect, Arduino Zero, Raspberry Pi Pico, XIAO SAMD21, XIAO RP2040 | `colcon_verylowmem.meta` | `cortex-m0plus-microros-0.0.1` | [Cortex-M0+](./docs/mcu-microros/cortex-m0plus-microROS-README.md) |
| Cortex-M3 | `cortex_m3` | Arduino Due | Generator uses `colcon_lowmem.meta`; upstream board table lists `colcon_verylowmem.meta` | `cortex-m3-microros-0.0.1` | [Cortex-M3](./docs/mcu-microros/cortex-m3-microROS-README.md) |
| Cortex-M4 | `cortex_m4` | Uno R4 WiFi/Minima, Wio Terminal, STM32-E407 | Generator uses `colcon_lowmem.meta`; the Uno R4 flavor here uses the project `colcon.meta` | `cortex-m4-microros-0.0.1` (general); Uno R4 is built at `uno-r4-microros-0.1.0` | [Cortex-M4](./docs/mcu-microros/cortex-m4-microROS-README.md) |
| OpenCR Cortex-M7 | `opencr1` | ROBOTIS OpenCR | `colcon.meta` | `opencr-microros-0.0.1` | [OpenCR](./docs/mcu-microros/opencr-cortex-m7-microROS-README.md) |
| Teensy 3.2 / 3.1 | `teensy32` | Teensy 3.1/3.2 | `colcon_lowmem.meta` | `teensy-3-2-microros-0.0.1` | [Teensy 3.2](./docs/mcu-microros/teensy-3-2-microROS-README.md) |
| Teensy 3.5 / 3.6 | `teensy35`, `teensy36` | Teensy 3.5/3.6 | `colcon_lowmem.meta` | `teensy-3-5-3-6-microros-0.0.1` | [Teensy 3.5/3.6](./docs/mcu-microros/teensy-3-5-3-6-microROS-README.md) |
| Teensy 4.x | `teensy4` | Teensy 4.0/4.1 | `colcon.meta` | `teensy-4-microros-0.0.1` | [Teensy 4](./docs/mcu-microros/teensy-4-microROS-README.md) |
| Portenta H7 M4 | `portenta-m4` (commented out upstream) | Portenta H7 M4 core | `colcon.meta` | `portenta-h7-m4-microros-0.0.1` | [Portenta H7 M4](./docs/mcu-microros/portenta-h7-m4-microROS-README.md) |
| Portenta H7 M7 | `portenta-m7` | Portenta H7 M7; Giga R1 and Opta are candidates requiring separate ABI checks | `colcon.meta` | `portenta-h7-m7-microros-0.0.1` | [Portenta H7 M7](./docs/mcu-microros/portenta-h7-m7-microROS-README.md) |
| Kakute F7 M7 | `kakutef7-m7` | Kakute F7 | `colcon.meta` | `kakute-f7-m7-microros-0.0.1` | [Kakute F7](./docs/mcu-microros/kakute-f7-m7-microROS-README.md) |
| ESP32 | `esp32` | ESP32 Dev Module / matching Xtensa ESP32 boards | `colcon.meta` | `esp32-microros-0.0.1` | [ESP32](./docs/mcu-microros/esp32-microROS-README.md) |
| ESP32-S3 | `esp32s3` (not in the upstream board support table) | Select and verify a matching ESP32-S3 board/core | `colcon.meta` | `esp32-s3-microros-0.0.1` | [ESP32-S3](./docs/mcu-microros/esp32-s3-microROS-README.md) |

### Cores without an explicit target in this pinned generator

The Arduino CLI core being installed does not itself provide a matching
micro-ROS archive. AVR, megaAVR, nRF52, Zephyr, and other board/core variants
not listed above need a separate feasibility review and, if viable, a new
toolchain target and runbook before they can be advertised as micro-ROS flavors.

