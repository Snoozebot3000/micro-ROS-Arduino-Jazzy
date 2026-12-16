# micro-ROS for Arduino board reference

## Update log

| Date | Update |
|---|---|
| 2026-12-13 | Added color indicators to the existing board statuses; no upstream recheck. |
| 2026-12-13 | Created the board table from the upstream release documentation linked below. |

**Last checked against upstream documentation:** 2026-12-13.

This is a reference to the boards listed by `micro_ros_arduino`, not a list
of images built by this repository. The entries describe what the upstream
documentation says for the **specific releases** below; they are not
independent hardware test results. A listing does not guarantee that every
board package, transport, sketch, or other release will work.

## How to read the table

The columns are ROS 2 distributions; their headings link to the matching
`micro_ros_arduino` release's board list:

- 🟩**S**: upstream marks the board **Supported**.
- 🟦**C**: upstream lists it as **community contributed**, without assigning
  the same support status as the first group.
- 🟨**U**: upstream lists it as **Not tested**.
- ⬜**-**: not listed in that release's board table. This does **not** prove
  that it cannot work.

The letters and dash also identify each status without relying on color.

These are documentation statuses, not a guarantee of compatibility for an
entire ROS distribution or every version of the Arduino library. Rolling is
a development distribution and can change. Lyrical is not included in the
matrix: no `lyrical` branch or Lyrical release of `micro_ros_arduino` was
found when checked; that does not prove that a custom build is impossible.

| Board | [Foxy 2.0.5](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.5-foxy/README.md#supported-boards) | [Galactic 2.0.5](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.5-galactic/README.md#supported-boards) | [Humble 2.0.8](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-humble/README.md#supported-boards) | [Iron 2.0.7](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.7-iron/README.md#supported-boards) | [Jazzy 2.0.8](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#supported-boards) | [Kilted 2.0.8](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-kilted/README.md#supported-boards) | [Rolling 2.0.8](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-rolling/README.md#supported-boards) | Important notes |
|---|---|---|---|---|---|---|---|---|
| Arduino Portenta H7, M7 core | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | Upstream lists the M7 core, not the M4 core. |
| Arduino Nano RP2040 Connect | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | Upstream lists `colcon_verylowmem.meta`. |
| ROBOTIS OpenCR | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | Uses a custom board package. |
| Teensy 4.0 | 🟨U | 🟨U | 🟨U | 🟨U | 🟨U | 🟨U | 🟨U | Teensyduino; see the upstream patch instructions. |
| Teensy 4.1 | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | Teensyduino; see the upstream patch instructions. |
| Teensy 3.1 / 3.2 | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | Teensyduino; upstream lists `colcon_lowmem.meta`. |
| Teensy 3.5 | 🟨U | 🟨U | 🟨U | 🟨U | 🟨U | 🟨U | 🟨U | Teensyduino; upstream lists `colcon_lowmem.meta`. |
| Teensy 3.6 | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | Teensyduino; upstream lists `colcon_lowmem.meta`. |
| ESP32 Dev Module | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | 🟩S | Upstream references the Espressif Arduino core v2.0.2; do not assume other ESP32 variants match. |
| Arduino Due | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | Upstream lists `colcon_verylowmem.meta` and documents a SAM board-package patch. |
| Arduino Zero | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | Upstream lists `colcon_verylowmem.meta`. |
| Kakute F7 | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | Upstream lists `colcon.meta`. |
| STM32-E407 | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | Upstream lists `colcon.meta`. |
| Wio Terminal | ⬜- | ⬜- | 🟦C | 🟦C | 🟦C | 🟦C | 🟦C | Upstream lists `colcon.meta`. |
| Raspberry Pi Pico | ⬜- | ⬜- | 🟦C | ⬜- | 🟦C | 🟦C | 🟦C | Upstream notes ESP-AT and `colcon_verylowmem.meta`. |
| Seeed Studio XIAO SAMD21 | ⬜- | ⬜- | 🟦C | ⬜- | 🟦C | 🟦C | 🟦C | Upstream notes ESP-AT and `colcon_verylowmem.meta`. |
| Seeed Studio XIAO RP2040 | ⬜- | ⬜- | 🟦C | ⬜- | 🟦C | 🟦C | 🟦C | Upstream notes ESP-AT and `colcon_verylowmem.meta`. |
| Arduino Giga R1 | ⬜- | ⬜- | 🟦C | ⬜- | 🟦C | 🟦C | 🟦C | Upstream lists `colcon.meta`; check board and core compatibility. |
| Arduino Uno R4 WiFi | ⬜- | ⬜- | 🟦C | ⬜- | 🟦C | 🟦C | 🟦C | This repository's Jazzy flavor has compiled a local sketch; hardware behavior has not been validated here. |
| Arduino Uno R4 Minima | ⬜- | ⬜- | 🟦C | ⬜- | 🟦C | 🟦C | 🟦C | Do not assume the WiFi flavor has been validated for Minima. |
| Arduino Opta | ⬜- | ⬜- | 🟦C | ⬜- | 🟦C | 🟦C | 🟦C | Upstream lists `colcon.meta`; this repository has not validated its board package or library ABI. |

The upstream releases for Humble, Jazzy, Kilted, and Rolling 2.0.8 also
mention an **ESP32-S3 build target**, but their board tables do not name a
specific ESP32-S3 board or mark one supported. Treat it as a target needing
board-specific validation, not as a tested board in the table.

## Before choosing a board

- Check the linked upstream release for its board package, library version,
  configuration, transport, and patch instructions. Its listed `.meta` file
  is a starting point, not proof that this repository uses the same settings.
- Use a compatible micro-ROS library for the exact board and compiler
  settings. Compile your sketch and test it on the board with the intended
  micro-ROS agent and transport.
- Check the [ROS 2 distribution lifecycle](https://docs.ros.org/en/rolling/Releases.html)
  before starting a project. Foxy, Galactic, Iron, and Kilted have reached
  end of life as of this check; Rolling is a changing development release.
- This repository currently builds only a Jazzy Uno R4 flavor; see the
  [image README](./README.md) and [flavor to-do list](./to-do.md) for its
  actual build and validation status.

## Important links

- Upstream board lists:
  [Foxy](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.5-foxy/README.md#supported-boards),
  [Galactic](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.5-galactic/README.md#supported-boards),
  [Humble](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-humble/README.md#supported-boards),
  [Iron](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.7-iron/README.md#supported-boards),
  [Jazzy](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#supported-boards),
  [Kilted](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-kilted/README.md#supported-boards),
  [Rolling](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-rolling/README.md#supported-boards).
- [micro-ROS for Arduino releases and release notes](https://github.com/micro-ROS/micro_ros_arduino/releases).
- [Jazzy library generator targets](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/extras/library_generation/library_generation.sh)
  and [board-package patch instructions](https://github.com/micro-ROS/micro_ros_arduino/blob/v2.0.8-jazzy/README.md#patch-arduino-board-for-support-precompiled-libraries).
- [micro-ROS configuration guide](https://micro.ros.org/docs/tutorials/advanced/microxrcedds_rmw_configuration/).
- [ROS 2 distributions and lifecycle dates](https://docs.ros.org/en/rolling/Releases.html).
- [This repository's image README](./README.md) and [flavor roadmap](./to-do.md).
