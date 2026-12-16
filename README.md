# Community Arduino + micro-ROS Builder

This project makes a Docker image for compiling Arduino sketches that use
micro-ROS. The image contains the tools and a prebuilt micro-ROS library, so
you do not need to build the library each time you compile a sketch. You can
use it on your computer or in a continuous integration (CI) workflow.

The project is being developed for the
[UMD@USG Mechatronics Engineering program](https://mechatronics.umd.edu/)
and shared with the wider Arduino and micro-ROS community.

## What is supported?

The current image, called `uno-r4-microros`, has been used to compile a
sketch for the **Arduino Uno R4 WiFi**. It contains:

- Arduino CLI 1.6.0 and the Arduino Renesas Uno board package, version 1.6.0.
- A custom `micro_ros_arduino` library based on version `v2.0.8-jazzy`.

The library has limits of three subscriptions and zero services, among other
settings described below. A successful compile does not prove that a sketch
works on hardware.

We plan to add separate images, or *flavors*, for other boards. There is no
single all-boards image: a board needs a matching micro-ROS library as well as
an Arduino board package. See the [board flavor to-do list](./to-do.md) for
planned work and the checks each flavor needs. The
[board reference](./boards.md) compares upstream board listings across
micro-ROS releases.

## Build the image

You need Docker and, for an uncached build, an internet connection. From this
repository's root folder, run:

```powershell
docker build -t micro-ros-arduino-builder:local .
```

The command downloads the tools and library sources needed for the build.
The image has been tested on `linux/amd64`; an ARM64 host image has not yet
been validated.

**Keep secrets and unnecessary files out of the Docker build context** (the
folder sent to Docker for the build). Files ignored by Git are not
automatically excluded.

## Compile a sketch

The following PowerShell example uses the local image you just built. Run it
from the root of your Arduino project, not this image repository, and replace
the sample sketch path with your own:

```powershell
$image = "micro-ros-arduino-builder:local"
$board = "arduino:renesas_uno:unor4wifi"

docker run --rm -v "${PWD}:/workspace" --workdir /workspace $image compile --fqbn $board --libraries /opt/libraries src/Arduino/ActuatorController
```

Docker makes your current project folder available inside the container as
`/workspace`. The image runs Arduino CLI, so the words after `$image` are
Arduino CLI commands and options. `--fqbn` selects the board by its fully
qualified board name; `--libraries /opt/libraries` points to the image's
libraries.

For a sketch that does not use micro-ROS, omit the libraries option:

```powershell
docker run --rm -v "${PWD}:/workspace" --workdir /workspace $image compile --fqbn $board src/TestbedCheckout
```

Both sketch paths are examples from a separate project; they are not included
in this repository. Before changing `$board`, check that an image with a
matching micro-ROS library exists for your board.

## Image versions

The locally tested image is named `uno-r4-microros-0.1.0`. It has **not yet
been published** to GitHub Container Registry (GHCR). After it is published
and made public, or you have permission to pull it, you can replace the local
image name in the example with:

```text
ghcr.io/snoozebot3000/micro-ros-arduino-builder:uno-r4-microros-0.1.0
```

The other flavors in the [to-do list](./to-do.md) are unbuilt placeholders
at `0.0.1`; their tags cannot be pulled. They need a compatible board
toolchain and micro-ROS library, plus a successful sketch test, before
publication.

## Add an Arduino library

The [Dockerfile](./Dockerfile) shows where to add a library from Arduino
Library Manager. The following example is a comment, so ArduinoJson is **not
installed** unless you remove the `#`:

```dockerfile
# RUN arduino-cli lib install "ArduinoJson@7.4.2"
```

To add a library:

1. Check that the library works with the board and that its license is
   suitable. Consider whether everyone using this flavor needs it. If not,
   you can add it to your own image based on this one instead.
2. At the marked location, add a command using the library's Library Manager
   name and a specific, tested version. Arduino CLI installs other libraries
   it depends on by default; pinning the main library does not necessarily
   pin those dependencies. Check and manage their versions too if you need
   repeatable builds. Use `--no-deps` only if you install the required
   dependencies yourself.
3. Rebuild the image and list its installed libraries:

   ```powershell
   docker build -t micro-ros-arduino-builder:local .
   docker run --rm micro-ros-arduino-builder:local lib list
   ```

4. Compile a sketch that uses the new library for the Uno R4 WiFi. Also
   repeat the micro-ROS example and project-sketch checks described below.
   Record the library version and flash and RAM use. Publish changes under
   a new image version rather than replacing an existing release.

The image installs Arduino CLI libraries in `/opt/libraries`. This location
also keeps them discoverable when a CI runner changes `HOME`. Do not replace
the included micro-ROS library with a Library Manager version: this image
builds its library with custom settings.

## How the image is built

The [Dockerfile](./Dockerfile) builds the image in two stages:

1. A micro-ROS builder image downloads `micro_ros_arduino` tag
   `v2.0.8-jazzy` and builds a library for Cortex-M4. The builder image is
   pinned by digest, a unique identifier for its contents. The Dockerfile
   copies our [`docker/colcon.meta`](./docker/colcon.meta) settings and
   changes the upstream build script to use them instead of
   `colcon_lowmem.meta`. When updating the upstream tag, check that this
   change still applies to its script.
2. A smaller Debian image receives Arduino CLI, the Renesas Uno board package,
   and the finished library, examples, and license files. The full micro-ROS
   build environment is not needed to compile sketches with this image.

### micro-ROS settings

The settings in [`docker/colcon.meta`](./docker/colcon.meta) limit the
library to one node, two publishers, three subscriptions, zero services,
one client, and a history setting of one. The library uses a custom
transport. These limits are set when the library is built; adding an
Arduino library does not change them.

If your project needs different limits, change the settings, rebuild the
image, and test memory use and behavior on your board. Other board flavors
will need their own settings and compatibility checks.

### Why is there a library link?

Arduino CLI looks for a prebuilt library in a folder matching the board's
processor and compiler settings. For the Uno R4 WiFi, the Dockerfile links
`src/cortex-m4/-mfpu=fpv4-sp-d16--mfloat-abi=hard/libmicroros.a` to
`src/cortex-m4/libmicroros.a`. This lets the CLI find the library without
keeping two copies.

Those settings include how the processor handles floating-point numbers.
Another Cortex-M4 board may use different settings, so this link alone does
not make the library compatible with it.

### Build consistency

The builder image, Arduino CLI, board package, and upstream micro-ROS tag
are pinned to reduce unexpected changes. Builds are not completely
reproducible, though: package indexes, system packages, and upstream
dependencies can change. Review those inputs when rebuilding a release.

## Validation and troubleshooting

- **Test your own sketch.** The Dockerfile also compiles and links the
  included `micro-ros_publisher` example for the Uno R4 WiFi. Docker may
  reuse a previous result from its build cache. The example does not test
  every library, setting, or application.
- **Test on hardware.** A project sketch has compiled locally, but compiling
  does not test uploading, connecting to a micro-ROS agent, communication,
  or running on the board.
- **Prebuilt library not found?** Check the compile output for the board's
  processor and compiler settings, and compare them with the library path
  above. Before copying or linking the library for another board, verify that
  the processor and floating-point settings are compatible.
- **Out of flash or RAM?** Review the compile output and micro-ROS settings.
  Lowering limits can reduce resource use but may also change what your
  application can do.
- **Board package missing?** Check the board name and the
  [flavor to-do list](./to-do.md). A library built for one board is not
  necessarily compatible with another.

## Releases and GHCR access

Maintainers can publish the Uno R4 image by running the
`Publish micro-ROS Arduino builder image` GitHub Actions workflow with a
version, or by pushing a Git tag such as `image-uno-r4-microros-v0.1.0`.
The resulting image tag has the form `uno-r4-microros-<version>`. The
workflow uses the repository's `GITHUB_TOKEN` with package write permission;
it does not require a separate personal token or repository secret.

Use a **new version** for each release rather than replacing an old tag. The
workflow checks for an existing tag, but this is not a guarantee: a registry
error or two releases running at the same time can defeat the check. Confirm
registry access, coordinate releases, and verify the tag and image digest
(its content identifier) in GHCR after publishing. Add future flavors only
after their builds and board tests pass.

GHCR packages are private by default. After the first successful publication,
change the package visibility to public if everyone should be able to pull
it. Otherwise, give each consuming repository permission to read the package
and authenticate its workflow before pulling.

## Contributing

Contributions and requests for more boards are welcome. When proposing a
board, include its model, fully qualified board name, board package and
version, micro-ROS generator target, build output, and flash and RAM use.
Call a flavor supported only after checking library compatibility and
compiling a representative sketch.

See [`LICENSE`](./LICENSE) for license terms.
