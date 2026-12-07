# Flutter with the Android SDK and the Linux desktop toolchain, on Ubuntu 24.04.
#
# Built on Cirrus Labs' last Flutter image (they stopped publishing in May 2026): it brings the Android SDK, Java 21
# and the image layout (/sdks/flutter, /opt/android-sdk-linux), and this replaces its Flutter with FLUTTER_VERSION
# from Google's release archive, checked against Google's SHA-256.
ARG BASE=ghcr.io/cirruslabs/flutter:3.44.0@sha256:46691e311715845de03a3ba4753a475476936805b29431b1f00f1816981033f8
FROM ${BASE}

ARG FLUTTER_VERSION
ARG FLUTTER_SHA256

# Security updates for the frozen base, and what `flutter build linux` needs.
RUN apt-get update \
 && apt-get upgrade -y --no-install-recommends \
 && apt-get install -y --no-install-recommends curl xz-utils clang cmake ninja-build pkg-config libgtk-3-dev \
 && rm -rf /var/lib/apt/lists/*

RUN test -n "$FLUTTER_VERSION" && test -n "$FLUTTER_SHA256" \
 && rm -rf /sdks/flutter \
 && curl -fsSL -o /tmp/flutter.tar.xz \
      "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" \
 && echo "${FLUTTER_SHA256}  /tmp/flutter.tar.xz" | sha256sum -c - \
 && tar -xJf /tmp/flutter.tar.xz -C /sdks \
 && rm /tmp/flutter.tar.xz \
 && git config --system --add safe.directory /sdks/flutter \
 && flutter config --no-analytics --no-cli-animations \
 && dart --disable-analytics \
 && flutter precache --android --linux \
 && yes | flutter doctor --android-licenses >/dev/null \
 && flutter --version

ENV FLUTTER_VERSION=${FLUTTER_VERSION}
