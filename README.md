<p align="center"><img src=".github/assets/banners/Main_Banner.webp" alt="H4nY Kernel - BakaSU Kernel Project for Redmi 7 (onclite)" width="800"></p>

<p align="center">
  <img src=".github/assets/badges/Linux.svg" alt="Linux: 4.9.337">
  <img src=".github/assets/badges/Version.svg" alt="Version: v0.2-dev">
  <img src=".github/assets/badges/Status.svg" alt="Status: Testing">
</p>

<p align="center">
  <img src=".github/assets/badges/Device.svg" alt="Device: Redmi 7">
  <img src=".github/assets/badges/Codename.svg" alt="Codename: onclite">
  <img src=".github/assets/badges/Arch.svg" alt="Architecture: ARM64">
</p>

<p align="center">
  <img src=".github/assets/badges/Root.svg" alt="Root: BakaSU">
  <img src=".github/assets/badges/SUSFS_Baseline.svg" alt="SUSFS Baseline: v2.3.0">
</p>

<p align="center">
  <img src=".github/assets/badges/Target_ROM.svg" alt="Target ROM: LineageOS 24.0">
  <img src=".github/assets/badges/License.svg" alt="License: GPL-2.0-only">
</p>

<p align="center">
  <a href="https://xdaforums.com/t/kernel-onc-onclite-a17-4-9-337-h4ny-kernel-bakasu-susfs-v2-3-0-unofficial-testing.4813510/"><img src=".github/assets/badges/XDA_Developers.svg" alt="XDA Developers"></a>
  <a href="https://github.com/H4nY-dev/android_kernel_xiaomi_onclite_bakasu_susfs"><img src=".github/assets/badges/Source_Code.svg" alt="Source Code"></a>
  <a href="https://github.com/H4nY-dev/H4nY-Kernel-Manager"><img src=".github/assets/badges/Kernel_Manager.svg" alt="Kernel Manager"></a>
</p>

<p align="center">
  <a href="https://github.com/H4nY-dev/android_kernel_xiaomi_onclite_bakasu_susfs/tree/main/docs"><img src=".github/assets/badges/Documentation.svg" alt="Documentation"></a>
  <a href="https://github.com/H4nY-dev"><img src=".github/assets/badges/Developer.svg" alt="Developer"></a>
</p>

<p align="center">
  <strong>Built for Onclite. Developed by H4nY_dev.</strong>
</p>

---

## Thread Navigation

<p align="left"><img src=".github/assets/banners/Thread_Navigation.webp" alt="Thread Navigation" width="400"></p>

| Project | Resources |
|---|---|
| [Introduction](#introduction) | [Download](#download) |
| [Features](#features) | [Installation](#installation) |
| [Compatibility](#compatibility) | [BakaSU Manager](#bakasu-manager) |
| [Project Status](#project-status) | [Recommended Setup](#recommended-setup) |
| [Screenshots](#screenshots) | [Build Environment](#build-environment) |
| [Source Code](#source-code) | [Known Issues](#known-issues) |
| [Bug Reports](#bug-reports) | [Roadmap](#roadmap) |
| [Changelog](#changelog) | [Credits & Thanks](#credits--thanks) |
| [Disclaimer](#disclaimer) | [FAQ](#faq) |
| [Technical Development](#technical-development) | [Back to Navigation](#thread-navigation) |

### XDA Community & Support

| Resource | Link |
|---|---|
| Project overview and installation | [Post #1](https://xdaforums.com/t/4813510/#post-90866511) |
| Changelog and development updates | [Post #2](https://xdaforums.com/t/4813510/#post-90866513) |
| Screenshots | [Post #3](https://xdaforums.com/t/4813510/#post-90866517) |
| FAQ and troubleshooting | [Post #4](https://xdaforums.com/t/4813510/#post-90869067) |
| Original LineageOS development | [hadad's ROM thread](https://xdaforums.com/t/4794009/) |

---

## Introduction

<p align="left"><img src=".github/assets/banners/Introduction.webp" alt="Introduction" width="400"></p>

H4nY Kernel is an unofficial Android kernel development
project designed for the Xiaomi Redmi 7 (onclite).

Based on Linux 4.9.337, the project focuses on device-specific
kernel development, BakaSU integration, SUSFS integration,
runtime diagnostics and controlled technical improvements.

Developed and maintained by **H4nY_dev**.

---

## Features

<p align="left"><img src=".github/assets/banners/Features.webp" alt="Features" width="400"></p>

- Linux 4.9.337 kernel base.
- ARM64 architecture.
- Device-specific development for onclite.
- Customized BakaSU integration.
- SUSFS v2.3.0 integration.
- AnyKernel3 packaging.
- Compatibility testing with LineageOS 24.0.
- Integration with H4nY Kernel Manager.
- Structured development and runtime validation.

Performance and battery-life improvements are not claimed
without comparative benchmark evidence.

### v0.2-dev Development Highlights

- Interactive CPU governor.
- Deadline I/O scheduler.
- Seven additional TCP congestion-control algorithms.
- FQ and FQ-CoDel queue disciplines.
- Original runtime defaults retained.
- Initial functional testing completed.

These changes do not establish comparative performance
or battery efficiency improvements.

---

## Compatibility

<p align="left"><img src=".github/assets/banners/Compatibility.webp" alt="Compatibility" width="400"></p>

| Component | Verified development environment |
|---|---|
| Device | Xiaomi Redmi 7 |
| Codename | onclite |
| Architecture | ARM64 |
| SoC | Qualcomm Snapdragon 632 |
| ROM | LineageOS 24.0 by hadad |
| Android | 17 |
| Android SDK | 37 |
| Kernel | Linux 4.9.337 |
| SELinux | Enforcing |

Compatibility with other devices, ROMs and Android versions
has not been established.

---

## Project Status

<p align="left"><img src=".github/assets/banners/Project_Status.webp" alt="Project Status" width="400"></p>

> [!WARNING]
> H4nY Kernel is currently a development and testing project.
> It is not a stable production release.

| Component | Current status |
|---|---|
| Kernel version | v0.2-dev |
| Development stage | Testing |
| Linux base | 4.9.337 |
| BakaSU reference | v4.2.0-rc3 |
| SUSFS baseline | v2.3.0 |
| Kernel Manager | v0.1-alpha |

Verified running kernel:

`4.9.337-H4nY-v0.2-dev-ge9588aa25128`

The BakaSU reference identifies the upstream baseline,
not the exact customized development revision.

---

## Download

<p align="left"><img src=".github/assets/banners/Download.webp" alt="Download" width="400"></p>

### H4nY Kernel

Follow the official project thread for available testing
packages, release information and installation requirements.

[H4nY Kernel on XDA Developers](https://xdaforums.com/t/kernel-onc-onclite-a17-4-9-337-h4ny-kernel-bakasu-susfs-v2-3-0-unofficial-testing.4813510/)

The public distribution repository contains two development
pre-releases:

| Version | Release status |
|---|---|
| [v0.2-dev](https://github.com/H4nY-dev/android_kernel_xiaomi_onclite_bakasu_susfs/releases/tag/v0.2-dev) | Current development pre-release |
| [v0.1-alpha](https://github.com/H4nY-dev/android_kernel_xiaomi_onclite_bakasu_susfs/releases/tag/v0.1-alpha) | Previous alpha pre-release |

Further distribution of affected kernel builds is paused
pending clarification of SUSFS licensing.

Existing release references are retained for transparency
and historical documentation, not as a recommendation
to install the affected builds.

### H4nY Kernel Manager

The optional companion application is available from its
dedicated public GitHub repository.

[H4nY Kernel Manager v0.1-alpha](https://github.com/H4nY-dev/H4nY-Kernel-Manager/releases/tag/v0.1-alpha)

[Download signed APK](https://github.com/H4nY-dev/H4nY-Kernel-Manager/releases/download/v0.1-alpha/H4nY-Kernel-Manager-0.1-alpha-release-signed.apk)

### Archived Release Checksums

Historical SHA256 references for release integrity
verification:

| Release artifact | SHA256 |
|---|---|
| v0.2-dev kernel ZIP | `a15fc146152cc9750a313f02b4b8b9714e341e6ec51f960af58fab18e3182d77` |
| v0.2-dev Source Kit | `ef01dd5f9b0ec037fcfef8bdd8f9d4620fa3db572af949d002010c4c6d0a81af` |
| v0.1-alpha kernel ZIP | `419f100cdcff047e3a825418cc616c34f8a1f5b737c42f855291593dbf8df36e` |

Checksums establish file integrity, not licensing
compliance or installation safety.

---

## Installation

<p align="left"><img src=".github/assets/banners/Installation.webp" alt="Installation" width="400"></p>

> [!WARNING]
> Installing an incompatible kernel may prevent the device
> from booting. Maintain a suitable backup and a verified
> recovery method before proceeding.

### Kernel installation

1. Confirm that the device is Xiaomi Redmi 7 (onclite).
2. Confirm ROM and kernel package compatibility.
3. Read the instructions accompanying the selected package.
4. Verify the package checksum when provided.
5. Follow the documented AnyKernel3 installation procedure.
6. Reboot and verify kernel operation.

The exact installation procedure depends on the selected
package and recovery environment.

### Companion APK Installation

H4nY Kernel Manager and BakaSU Manager are separate Android applications.

Android developer verification requirements are being introduced progressively on certified Android devices, with global expansion planned throughout 2027.

- APK distribution through GitHub remains possible.
- ADB installation remains supported.
- Android provides an Advanced Flow for installing unregistered applications on applicable devices.
- Installation requirements may vary depending on device certification, Android version, regional rollout and system configuration.

Android developer verification applies to application installation and registration, not to AnyKernel3 kernel ZIP flashing.

Always download applications from trusted project sources and verify published checksums when available.

**Official documentation:**

- [Android Developer Verification](https://developer.android.com/developer-verification)
- [Frequently Asked Questions](https://developer.android.com/developer-verification/guides/faq)

### Historical Recovery Compatibility

The following observations refer to v0.1-alpha:

| Recovery | Historical validation |
|---|---|
| Lineage Recovery | Installation tested successfully |
| OrangeFox Recovery | ADB sideload tested successfully |
| OrangeFox direct ZIP installation | Not verified |
| TWRP | Not verified |

These historical results do not establish compatibility
with every subsequent kernel or recovery version.

---

## BakaSU Manager

<p align="left"><img src=".github/assets/banners/BakaSU_Manager.webp" alt="BakaSU Manager" width="400"></p>

H4nY Kernel integrates a customized BakaSU development
revision with device-specific compatibility changes.

| Component | Version |
|---|---|
| Upstream reference | v4.2.0-rc3 |
| Customized revision | v4.2.0-rc3-139-gee8619b6 |
| Observed Manager version | v4.2.0-rc3 |
| Observed Manager build | 35309 |

Customized BakaSU source revision:

`ee8619b65397739d7b60036d3143731d5a32816c`

### SUSFS integration

| Component | Observed value |
|---|---|
| Source baseline | v2.3.0 |
| Reported runtime version | v2.3.0 |
| Runtime version comparison | Matches baseline |
| SELinux | Enforcing |

The matching runtime version does not establish that
every SUSFS feature has been functionally validated.

H4nY Kernel Manager complements BakaSU Manager and
does not replace its root-management responsibilities.

### Historical Manager Reference

| Property | Reference |
|---|---|
| Manager version | v4.2.0-rc3 |
| Build | 35309 |
| Architecture | arm64-v8a |
| Historical APK | `BakaSU_v4.2.0-rc3_35309-arm64-v8a-release.apk` |

Historical SHA256:

`bb3cf8cd3b9ffad000143c87f521074d675672ba0c803c444c50262e26c2fd69`

This checksum identifies the previously documented
Manager artifact. Current availability and compatibility
with other Manager builds are not guaranteed.

---

## Recommended Setup

<p align="left"><img src=".github/assets/banners/Recommended_Setup.webp" alt="Recommended Setup" width="400"></p>

The current reference environment consists of:

- Xiaomi Redmi 7 (onclite).
- LineageOS 24.0 by hadad.
- Android 17.
- H4nY Kernel v0.2-dev.
- Compatible BakaSU Manager.
- SELinux Enforcing.
- Optional H4nY Kernel Manager v0.1-alpha.

Keep a reliable recovery method available and avoid
unverified combinations of system modifications.

---

## Screenshots

<p align="left"><img src=".github/assets/banners/Screenshots.webp" alt="Screenshots" width="400"></p>

Real screenshots captured on the onclite development
device using H4nY Kernel Manager v0.1-alpha.

<p align="center">
  <img src=".github/assets/screenshots/Kernel_Overview.webp" width="220" alt="H4nY Kernel overview">
  <img src=".github/assets/screenshots/Root_and_Kernel_Integration.webp" width="220" alt="BakaSU and SUSFS integration diagnostics">
</p>

<p align="center">
  <img src=".github/assets/screenshots/CPU_Monitoring.webp" width="220" alt="CPU monitoring">
  <img src=".github/assets/screenshots/RAM_Monitoring.webp" width="220" alt="RAM and ZRAM monitoring">
</p>

The displayed values represent actual device observations,
not controlled performance benchmarks.

---

## Build Environment

<p align="left"><img src=".github/assets/banners/Build_Environment.webp" alt="Build Environment" width="400"></p>

| Component | Development configuration |
|---|---|
| Host OS | Debian GNU/Linux 13 |
| Host architecture | x86_64 |
| Kernel architecture | ARM64 |
| v0.2-dev compiler | Proton Clang 13.0.0 |
| v0.2-dev linker | LLD 13.0.0 |
| Toolchain revision | `9fb011b183fe` |
| Host GCC | 14.2.0 |
| GNU Binutils | 2.44 |
| Release configuration | Archived v0.2-dev `.config` |
| Kernel image | Image.gz-dtb |
| Packaging | AnyKernel3 |

The earlier development baseline used Proton Clang
12.0.0-git. The archived v0.2-dev build reference
identifies Clang and LLD 13.0.0.

The exact source revisions, configuration and toolchain
must be preserved for build reproduction.

Independent standalone and byte-identical build
reproducibility have not been established.

---

## Source Code

<p align="left"><img src=".github/assets/banners/Source_Code.webp" alt="Source Code" width="400"></p>

H4nY Kernel uses Git-based development and separate
public distribution materials.

| Resource | Reference |
|---|---|
| Public distribution repository | [H4nY Kernel](https://github.com/H4nY-dev/android_kernel_xiaomi_onclite_bakasu_susfs) |
| Default branch | `main` |
| Companion application | [H4nY Kernel Manager](https://github.com/H4nY-dev/H4nY-Kernel-Manager) |
| BakaSU upstream | [BakaSU](https://github.com/Baka-SU/BakaSU) |
| SUSFS upstream | [simonpunk/susfs4ksu](https://gitlab.com/simonpunk/susfs4ksu) |
| Linux 4.9 SUSFS port | [wxx9248/susfs4ksu](https://github.com/wxx9248/susfs4ksu) |
| Linux kernel license | [GPLv2](LICENSE) |
| Build script | [build.sh](build.sh) |
| Development history | [CHANGELOG.md](CHANGELOG.md) |

### Release Source Materials

The v0.2-dev release includes an archived Source Kit
containing source snapshots, build configuration,
build scripts, installer materials and revision metadata.

[Source Kit release reference](https://github.com/H4nY-dev/android_kernel_xiaomi_onclite_bakasu_susfs/releases/tag/v0.2-dev)

The private development repositories retain the
development history and exact source revisions.

Complete standalone build reproducibility and final
licensing compliance have not been independently established.

### Licensing Transparency

H4nY Kernel is based on the GPL-2.0-only licensed
Linux kernel and integrates SUSFS components
distributed under GPL-3.0.

The licensing compatibility of this integration
remains unresolved. Upstream clarification has
been requested.

- [Upstream licensing discussion - Issue #62](https://gitlab.com/simonpunk/susfs4ksu/-/issues/62)

This notice is provided for transparency and does
not constitute a licensing exception or a
declaration of full license compliance.

## Known Issues

<p align="left"><img src=".github/assets/banners/Known_Issues.webp" alt="Known Issues" width="400"></p>

- Development and testing status.
- Compatibility outside the reference environment is unverified.
- Extended SUSFS functional validation remains pending.
- Long-term stability testing is incomplete.
- Comparative performance and battery benchmarks are unavailable.
- Application compatibility cannot be guaranteed.

---

## Bug Reports

<p align="left"><img src=".github/assets/banners/Bug_Reports.webp" alt="Bug Reports" width="400"></p>

Report reproducible issues through the official
H4nY Kernel XDA Developers thread.

Include the following information when available:

- Device and ROM version.
- Exact kernel version.
- Relevant root and integration versions.
- Description of the issue.
- Steps to reproduce.
- Relevant diagnostic logs.

Remove personal information and sensitive identifiers
before sharing diagnostic material.

[Official XDA Developers thread](https://xdaforums.com/t/kernel-onc-onclite-a17-4-9-337-h4ny-kernel-bakasu-susfs-v2-3-0-unofficial-testing.4813510/)

### H4nY Kernel Diagnostics v1.2

The project provides a read-only diagnostic utility
that generates local, timestamped reports.

- [Diagnostic script](tools/h4ny-kernel-diagnostics.sh)
- [Documentation and usage](docs/DIAGNOSTICS.md)

Review diagnostic reports for sensitive information
before sharing them.

---

## Roadmap

<p align="left"><img src=".github/assets/banners/Roadmap.webp" alt="Roadmap" width="400"></p>

Development priorities:

- Continued device-specific compatibility testing.
- BakaSU integration validation.
- Extended SUSFS functional validation.
- Kernel stability assessment.
- Controlled performance and power-consumption evaluation.
- Documentation and companion application integration.

Future releases depend on successful technical validation.

---

## Changelog

<p align="left"><img src=".github/assets/banners/Changelog.webp" alt="Changelog" width="400"></p>

### v0.2-dev

- Continued onclite kernel development.
- Customized BakaSU integration.
- SUSFS v2.3.0 integration.
- Device runtime validation.
- H4nY Kernel Manager integration testing.

### v0.1-alpha

- Initial H4nY Kernel development milestone.
- Device-specific kernel build and packaging foundation.

Detailed source changes are maintained in Git history.

### Detailed Development History

- [Full project changelog](CHANGELOG.md)
- [XDA development updates](https://xdaforums.com/t/4813510/#post-90866513)

---

## Credits & Thanks

<p align="left"><img src=".github/assets/banners/Credits.webp" alt="Credits and Thanks" width="400"></p>

H4nY Kernel builds upon the work of the Android and
Linux open-source communities.

| Developer / Project | Contribution |
|---|---|
| H4nY_dev | H4nY Kernel development and maintenance |
| hadad | Onclite kernel and ROM development |
| BakaSU Team | BakaSU root solution |
| SUSFS contributors | SUSFS development |
| osm0sis | AnyKernel3 |
| LineageOS Team | Android ROM development |
| Linux Kernel Community | Linux kernel development |
| Proton Clang contributors | Compiler toolchain |
| XDA Developers Community | Community support and knowledge sharing |

Special thanks to all developers, contributors and testers
whose work makes this project possible.

### Upstream Contributors & References

| Contributor | Project |
|---|---|
| [hadad](https://codeberg.org/hadad/android_kernel_xiaomi_onclite) | Onclite kernel and LineageOS development |
| [Dhina17](https://github.com/Dhina17) | Onclite device and kernel development |
| [BakaSU Team](https://github.com/Baka-SU/BakaSU) | BakaSU |
| [simonpunk](https://gitlab.com/simonpunk/susfs4ksu) | Original SUSFS project |
| [wxx9248](https://github.com/wxx9248/susfs4ksu) | SUSFS Linux 4.9 port |
| [tiann and contributors](https://github.com/tiann/KernelSU) | KernelSU |
| [kdrag0n](https://github.com/kdrag0n/proton-clang) | Proton Clang |
| [osm0sis](https://github.com/osm0sis/AnyKernel3) | AnyKernel3 |

Acknowledgements do not replace applicable copyright
notices, license terms or distribution permissions.

---

## Disclaimer

<p align="left"><img src=".github/assets/banners/Disclaimer.webp" alt="Disclaimer" width="400"></p>

H4nY Kernel is an unofficial development and testing project.

The software is provided without warranty, subject to
the applicable license terms.

Installing a custom kernel or modifying system-level
components may result in:

- Boot failures.
- System instability.
- Application incompatibility.
- Data loss.
- Reduced device security.

Users should understand the risks, maintain appropriate
backups and ensure that a reliable recovery method is available.

H4nY Kernel is not officially affiliated with Xiaomi,
Google or the LineageOS project.

---

## FAQ

<p align="left"><img src=".github/assets/banners/FAQ.webp" alt="Frequently Asked Questions" width="400"></p>

**Is H4nY Kernel stable?**

No. The current version is a development and testing build.

**Which devices are supported?**

Xiaomi Redmi 7 (onclite) is the current development target.

**Does H4nY Kernel support other ROMs?**

Compatibility outside the verified LineageOS 24.0 test
environment has not been established.

**Does H4nY Kernel include root support?**

Yes. A customized BakaSU development revision is integrated.

**Is SUSFS fully functional?**

SUSFS v2.3.0 is integrated and the reported runtime version
matches the baseline. Extended functional validation
is still required.

**Is H4nY Kernel Manager required?**

No. It is an optional companion application.

**Does H4nY Kernel Manager replace BakaSU Manager?**

No. Both applications serve different purposes.

**Does H4nY Kernel improve performance or battery life?**

No validated comparative benchmarks are currently available.

**Is application compatibility guaranteed?**

No. Root access and custom system modifications may
affect application compatibility.

**Where can I follow development?**

Through the official H4nY Kernel XDA Developers thread.

---

## Technical Development

<p align="left"><img src=".github/assets/banners/Technical_Development.webp" alt="Technical Development" width="400"></p>

H4nY Kernel development follows a structured,
evidence-based engineering approach.

### Development Principles

- Device-specific compatibility.
- Controlled source modifications.
- Documented build procedures and pinned source revisions.
- Incremental integration.
- Runtime validation.
- Transparent documentation.
- Version-controlled development.
- Preservation of upstream licensing.

### H4nY Development Ecosystem

<p align="center">
  <img src=".github/assets/diagrams/H4nY_Development_Ecosystem.webp" width="640" alt="H4nY Development Ecosystem connecting H4nY Kernel and H4nY Kernel Manager with the onclite platform">
</p>

H4nY Kernel and H4nY Kernel Manager are complementary
projects maintained within the H4nY development ecosystem.

Both projects retain independent versioning, licensing
and development roadmaps.

### Existing Technical Documentation

- [Historical integration documentation](docs/ROOT_HIDING.md)
- [Kernel diagnostics documentation](docs/DIAGNOSTICS.md)

These documents are retained as technical references.

---

<p align="center">
  <strong>Built for Onclite. Developed by H4nY_dev.</strong>
</p>

<p align="center">
  <a href="#thread-navigation">Back to Navigation</a>
</p>
