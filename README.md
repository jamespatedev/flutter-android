# flutter-android

Docker images with Flutter, the Android SDK and the Linux desktop toolchain, for CI and for building without a local
SDK.

```sh
docker run --rm -v "$PWD:/app" -w /app ghcr.io/jamespatedev/flutter-android:3.50.3 flutter build apk
```

Status: built for my own projects and updated when they move to a new Flutter. Each tag is one Flutter stable release.

## Why

[Cirrus Labs' Flutter images](https://github.com/cirruslabs/docker-images-flutter) were the common choice and stopped
updating in May 2026, at Flutter 3.44.0. These start from that last image, which brings the Android SDK, Java 21 and
the same layout, so they drop in where `ghcr.io/cirruslabs/flutter` was used.

## What's inside

- Flutter (`/sdks/flutter`), from Google's release archive, checked against Google's published SHA-256.
- The Android SDK (`/opt/android-sdk-linux`), licenses accepted, Android artifacts precached.
- The Linux desktop toolchain for `flutter build linux`: clang, CMake, Ninja, pkg-config, GTK 3.
- Ubuntu 24.04 with the security updates available when the image was built. Analytics are off.

## Tags

| Tag | |
| --- | --- |
| `3.50.2` | Flutter 3.50.2 |
| `3.50.3` | Flutter 3.50.3 |
| `latest` | the newest version built |

Versions are listed in [`versions`](versions). Each image is rebuilt on every change and monthly for Ubuntu security
updates, so a tag moves; pin a digest (`flutter-android:3.50.3@sha256:...`) for builds that must not change. Before a
tag is pushed, it builds a new Android app and a new Linux app. Images are `linux/amd64` and carry a
[build provenance attestation](https://docs.github.com/en/actions/security-for-github-actions/using-artifact-attestations):

```sh
gh attestation verify oci://ghcr.io/jamespatedev/flutter-android:3.50.3 --owner jamespatedev
```

## Licenses

The Dockerfile and workflow are MIT. The images contain software under its own terms: Flutter (BSD-3-Clause), Ubuntu
packages, and the Android SDK, which is under the
[Android Software Development Kit License Agreement](https://developer.android.com/studio/terms). By using an image you
accept those terms.

## Contributing

Issues are welcome; pull requests aren't accepted.
