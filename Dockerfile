FROM microros/micro_ros_static_library_builder:jazzy@sha256:f06c5d5ade3136f781404277e6e3e2ad0de8e720e0cccc0a8253bfa7ab3a80de AS micro-ros-builder

WORKDIR /project

# Build the archive once for the target MCU instead of rebuilding it per sketch.
RUN git clone --depth 1 --branch v2.0.8-jazzy https://github.com/micro-ROS/micro_ros_arduino.git /project

COPY docker/colcon.meta /project/extras/library_generation/colcon.meta

# Upstream's Cortex-M4 branch selects colcon_lowmem.meta; use this project's
# entity limits instead. Recheck this substitution when changing upstream tags.
RUN sed -i '/cortex_m4_toolchain.cmake/s@colcon_lowmem.meta@colcon.meta@' /project/extras/library_generation/library_generation.sh \
    && MICROROS_LIBRARY_FOLDER=extras /entrypoint.sh -p cortex_m4 \
    && test -s /project/src/cortex-m4/libmicroros.a \
    && test -f /project/library.properties \
    && test -f /project/src/micro_ros_arduino.h

FROM debian:bookworm-slim

ARG ARDUINO_CLI_VERSION=1.6.0
ARG RENESAS_CORE_VERSION=1.6.0

# Keep cores in /opt/arduino and map USER to /opt so /opt/libraries is auto-discovered
# even when GitHub Actions overrides HOME=/github/home
ENV ARDUINO_DIRECTORIES_DATA=/opt/arduino/data \
    ARDUINO_DIRECTORIES_DOWNLOADS=/opt/arduino/downloads \
    ARDUINO_DIRECTORIES_USER=/opt

RUN set -eu; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates curl; \
    rm -rf /var/lib/apt/lists/*; \
    curl -fsSL "https://downloads.arduino.cc/arduino-cli/arduino-cli_${ARDUINO_CLI_VERSION}_Linux_64bit.tar.gz" -o /tmp/arduino-cli.tar.gz; \
    tar -xzf /tmp/arduino-cli.tar.gz -C /usr/local/bin arduino-cli; \
    rm /tmp/arduino-cli.tar.gz; \
    arduino-cli version; \
    arduino-cli core update-index; \
    arduino-cli core install "arduino:renesas_uno@${RENESAS_CORE_VERSION}"

# Optional Arduino Library Manager additions go here, in the final image.
# Example only (not installed): uncomment and pin a version after checking its
# license, dependencies, Uno R4 compatibility, and impact on image consumers.
# RUN arduino-cli lib install "ArduinoJson@7.4.2"
# See README.md for dependency pinning, validation, and release guidance.

COPY --from=micro-ros-builder /project/library.properties /opt/libraries/micro_ros_arduino/library.properties
COPY --from=micro-ros-builder /project/src /opt/libraries/micro_ros_arduino/src
COPY --from=micro-ros-builder /project/examples /opt/libraries/micro_ros_arduino/examples
COPY --from=micro-ros-builder /project/LICENSE /project/NOTICE /project/3rd-party-licenses.txt /opt/libraries/micro_ros_arduino/

# Arduino CLI selects a flags-specific archive for Uno R4's hard-float ABI.
# The symlink avoids duplicating the archive; this path is not a generic M4 ABI.
# Compile and link an upstream example to catch missing or incompatible files.
RUN test -s /opt/libraries/micro_ros_arduino/src/cortex-m4/libmicroros.a \
    && test -f /opt/libraries/micro_ros_arduino/src/micro_ros_arduino.h \
    && mkdir -p /opt/libraries/micro_ros_arduino/src/cortex-m4/-mfpu=fpv4-sp-d16--mfloat-abi=hard \
    && ln -s ../libmicroros.a /opt/libraries/micro_ros_arduino/src/cortex-m4/-mfpu=fpv4-sp-d16--mfloat-abi=hard/libmicroros.a \
    && test -s /opt/libraries/micro_ros_arduino/src/cortex-m4/-mfpu=fpv4-sp-d16--mfloat-abi=hard/libmicroros.a \
    && arduino-cli compile \
        --fqbn arduino:renesas_uno:unor4wifi \
        /opt/libraries/micro_ros_arduino/examples/micro-ros_publisher

WORKDIR /workspace

ENTRYPOINT ["arduino-cli"]