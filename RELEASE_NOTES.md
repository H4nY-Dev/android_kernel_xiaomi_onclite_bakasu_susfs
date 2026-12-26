# H4nY Kernel v0.2-dev | Android 17

**Development Pre-release**

The next development milestone of H4nY Kernel
for Xiaomi Redmi 7 introduces additional CPU,
storage and networking configuration options
while retaining the original runtime defaults.

## Device Compatibility

| Component | Specification |
|---|---|
| Device | Xiaomi Redmi 7 (onclite) |
| Platform | Snapdragon 632 |
| ROM | LineageOS 24.0 |
| Android | 17 |
| Linux | 4.9.337 |
| Architecture | ARM64 / Non-GKI |
| BakaSU Manager | v4.2.0-rc3 (35309) |
| SUSFS integration | v2.3.0 source baseline |

## What's New

### CPU

- Added Interactive governor.
- Preserved EAS, WALT and SchedTune support.
- Preserved original CPU frequency limits.

### Storage

- Added Deadline I/O scheduler.
- Retained CFQ as the default scheduler.

### Networking

Added seven TCP congestion-control algorithms:

- BBR
- Westwood
- HTCP
- Vegas
- Veno
- YeAH
- Illinois

Added two network queue disciplines:

- FQ
- FQ-CoDel

### Development and Diagnostics

- Dedicated development branch and build configuration.
- Validated effective kernel configuration.
- H4nY TCP Tester v1.0.
- H4nY Kernel Diagnostics v1.2.

## Runtime Defaults

| Component | Default |
|---|---|
| CPU governor | Schedutil |
| I/O scheduler | CFQ |
| TCP congestion control | CUBIC |
| Network qdisc | pfifo_fast |

The new options are available without changing
the existing runtime defaults.

## Tested Functionality

- BakaSU Manager recognition
- Root access
- SELinux Enforcing
- LTE mobile data
- Wi-Fi and hotspot
- Bluetooth
- Incoming and outgoing calls
- Camera and video recording
- Speaker and microphone
- Fingerprint sensor
- Internal storage and SD card
- System responsiveness

### Technical Validation

- Kernel compilation: PASS
- Android boot: PASS
- Effective configuration: 20/20 PASS
- TCP algorithms: 9/9 functional tests passed
- FQ and FQ-CoDel: activation tests passed
- CPU and I/O configuration restoration: PASS
- Source snapshot verification: 63,185/63,185
- AnyKernel3 reference verification: 12/12 PASS
- Archive SHA256 verification: 25/25 PASS

## Build Information

Kernel release:

4.9.337-H4nY-v0.2-dev-ge9588aa25128

Build date: December 25, 2026.

Compiler: Proton Clang 13.0.0.

Linker: LLD 13.0.0.

AnyKernel3 upstream reference:

41f04bdb4ee30a44e429c2c1131d5e8bb32b15f1

Package:

H4nY-Kernel-v0.2-dev-ONCLITE-20261225-133141.zip

SHA256:

a15fc146152cc9750a313f02b4b8b9714e341e6ec51f960af58fab18e3182d77

## Known Limitations

This development build is not a stable release.

- Long-term stability remains under evaluation.
- Battery life improvements have not been established.
- TCP tests were performed using local loopback.
- FQ and FQ-CoDel activation was verified without
  benchmarking traffic performance.
- A known boot-time ARM64 CPU feature variation
  warning remains present.
- Additional FBE and individual SUSFS validation
  is pending.

## Distribution Status

This release remains an unpublished development draft.

Verified source snapshots and installer materials
have been prepared locally.

The v0.2-dev Source Kit has been assembled and
its archive integrity and SHA256 verified.
Standalone archive-based compilation remains unverified.

Public source availability
and complete corresponding-source verification remain pending.

Public distribution is pending resolution of
source availability and licensing requirements.

Keep a verified boot partition backup before
installing any development kernel.

## Next Development Milestones

- Continued v0.2-dev validation
- v0.3-dev OrangeFox Recovery 12.0 compatibility testing
- Direct ZIP installation testing from internal storage and SD card
- v0.3-dev governor experiments

Planned governors for v0.3-dev:

- blu_schedutil
- pwrutilx

## Credits

Special thanks to hadad, Dhina17, the BakaSU Team,
simonpunk, wxx9248, KernelSU contributors,
kdrag0n and osm0sis.

---

**H4nY-Dev**

Let's keep the Xiaomi Redmi 7 alive!
