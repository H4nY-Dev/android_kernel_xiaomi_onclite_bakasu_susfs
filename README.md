# H4nY Kernel | Xiaomi Redmi 7 (onclite)

![Kernel](https://img.shields.io/badge/Linux-4.9.337-blue)
![Android](https://img.shields.io/badge/Android-17-green)
![Version](https://img.shields.io/badge/Version-v0.2--dev-blue)
![BakaSU Manager](https://img.shields.io/badge/BakaSU_Manager-v4.2.0--rc3-orange)
![SUSFS](https://img.shields.io/badge/SUSFS-v2.3.0-blue)
![Status](https://img.shields.io/badge/Status-Development-yellow)

An independent custom kernel development project
for the Xiaomi Redmi 7.

## Documentation

- [Changelog](CHANGELOG.md)
- [Release notes](RELEASE_NOTES.md)
- [Test results](TEST_RESULTS.md)
- [Build documentation](BUILD.md)

## Project Status

H4nY Kernel v0.2-dev has successfully completed
initial functional testing.

The existing v0.1-alpha remains the original
public alpha reference. Version v0.2-dev is
prepared for public development testing.

## Technical Specifications

| Component | Specification |
|---|---|
| Device | Xiaomi Redmi 7 (onclite) |
| Platform | Qualcomm Snapdragon 632 |
| Architecture | ARM64 / Non-GKI |
| Linux kernel | 4.9.337 |
| ROM | LineageOS 24.0 |
| Android | 17 |
| BakaSU Manager | v4.2.0-rc3 (35309) |
| SUSFS integration | v2.3.0 source baseline |
| CPU scheduling | EAS / WALT / SchedTune |
| Compiler | Proton Clang 13.0.0 |
| Linker | LLD 13.0.0 |
| Packaging | AnyKernel3 (`41f04bd`) |

### Current Development Build

4.9.337-H4nY-v0.2-dev-ge9588aa25128

## CPU Governors

| Governor | Availability |
|---|---|
| Schedutil | Available / runtime default |
| Interactive | New |
| Performance | Available |
| Powersave | Available |
| Ondemand | Available |
| Conservative | Available |
| Userspace | Available |

## I/O Schedulers

- CFQ (default)
- Deadline (new)
- NOOP

## TCP Congestion Control

- Reno
- CUBIC (default)
- BBR (new)
- Westwood (new)
- HTCP (new)
- Vegas (new)
- Veno (new)
- YeAH (new)
- Illinois (new)

All nine algorithms passed local functional
TCP transfer tests.

## Network Queue Disciplines

- FQ (new)
- FQ-CoDel (new)

Both passed isolated activation and cleanup tests.
Traffic performance has not yet been benchmarked.

The global default remains pfifo_fast.

## Functional Testing

| Component | Result |
|---|---|
| Kernel compilation | PASS |
| Android startup | PASS |
| SELinux Enforcing | PASS |
| Root access | PASS |
| BakaSU Manager recognition | PASS |
| LTE mobile data | PASS |
| Wi-Fi | PASS |
| Wi-Fi hotspot | PASS |
| Bluetooth | PASS |
| Incoming and outgoing calls | PASS |
| Camera and video recording | PASS |
| Speaker and microphone | PASS |
| Fingerprint sensor | PASS |
| Internal storage | PASS |
| SD card | PASS |
| System responsiveness | PASS |

Additional verification included CPU governor
switching, sequential storage tests and TCP
loopback transfers.

Original runtime defaults were restored
after testing.

These results do not establish long-term stability,
improved battery life or real-world network gains.

## Diagnostic Tools

### H4nY Kernel Diagnostics v1.2

Read-only diagnostic reports covering kernel,
memory, storage, CPU, thermal and power statistics.

- [Diagnostic script](tools/h4ny-kernel-diagnostics.sh)
- [Diagnostic documentation](docs/DIAGNOSTICS.md)

### H4nY TCP Tester v1.0

A native ARM64 utility developed for local
TCP congestion-control functional testing.

- Static executable
- Per-socket algorithm selection
- Transfer integrity verification
- Local throughput measurement
- No external network required

## Known Limitations

- Long-term stability and battery efficiency
  require further validation.
- Individual SUSFS features and FBE scenarios
  require additional verification.
- Loopback TCP results do not represent
  LTE or internet performance.
- A boot-time ARM64 CPU feature variation warning
  was observed during v0.2-dev testing.
- Complete public build reproducibility has
  not yet been established.

## Development Roadmap

| Version | Status |
|---|---|
| v0.1-alpha | Public reference release |
| v0.2-dev | Initial functional tests completed |
| v0.3-dev | Planned |

### Planned v0.3-dev Features

- OrangeFox Recovery 12.0 compatibility validation
  (ADB sideload succeeded with v0.1-alpha;
  direct ZIP installation remains untested)
- Direct ZIP installation testing from internal storage and SD card
- blu_schedutil
- pwrutilx
- EAS/WALT compatibility review
- CPU frequency management experiments
- Controlled performance and efficiency testing

These features are not included in v0.2-dev.

## Downloads

[H4nY Kernel v0.1-alpha](https://github.com/H4nY-Dev/android_kernel_xiaomi_onclite_bakasu_susfs/releases/tag/v0.1-alpha)

[H4nY Kernel v0.2-dev](https://github.com/H4nY-Dev/android_kernel_xiaomi_onclite_bakasu_susfs/releases/tag/v0.2-dev)

Development pre-release for public testing.

Always verify device compatibility and SHA256
checksums before installation.

## Disclaimer

This is an unofficial development project.

Flashing a custom kernel may cause boot failures
or data loss. Keep verified boot partition backups
and a working recovery environment.

Development builds are not stable releases.

## Credits & Special Thanks

- [hadad](https://codeberg.org/hadad/android_kernel_xiaomi_onclite)
- [Dhina17](https://github.com/Dhina17)
- [BakaSU Team](https://github.com/Baka-SU/BakaSU)
- [SUSFS contributors](https://github.com/wxx9248/susfs4ksu)
  - simonpunk and wxx9248
- [KernelSU contributors](https://github.com/tiann/KernelSU)
- [kdrag0n](https://github.com/kdrag0n/proton-clang)
- [osm0sis](https://github.com/osm0sis/AnyKernel3)

## License and Source Availability

The Linux kernel is licensed under GPL-2.0-only,
unless explicitly stated otherwise in individual files.

Exact committed source snapshots have been
prepared and verified locally.

The v0.2-dev Source Kit includes source snapshots,
build reference materials, configuration, DTB,
installer materials and SHA256 manifests.
Standalone archive-based compilation has not
been verified.

The source snapshot audit verified 63,185 files.
AnyKernel3 reference files matched upstream
revision `41f04bd` in all 12 comparisons.

The kernel and BakaSU development repositories
remain private. Verified source snapshots are included
in the release Source Kit. Complete corresponding-source
verification and license compatibility remain under review.

## XDA Community & Support

| Section | Link |
|---|---|
| Project overview and installation | [Post #1](https://xdaforums.com/t/4813510/#post-90866511) |
| Changelog and development updates | [Post #2](https://xdaforums.com/t/4813510/#post-90866513) |
| Screenshots | [Post #3](https://xdaforums.com/t/4813510/#post-90866517) |
| FAQ and troubleshooting | [Post #4](https://xdaforums.com/t/4813510/#post-90869067) |

For the original ROM, visit [hadad's LineageOS 24.0 development thread](https://xdaforums.com/t/4794009/).

---

**Developed by H4nY-Dev**

Let's keep the Xiaomi Redmi 7 alive!
