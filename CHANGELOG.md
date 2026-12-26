# H4nY Kernel - Changelog

## v0.2-dev - December 25-26, 2026

**Development build - Initial functional testing completed**

**Availability:** Internal testing only. Not publicly released.
The current public release remains v0.1-alpha.

Kernel: 4.9.337-H4nY-v0.2-dev-ge9588aa25128

### Added - CPU Governors

- Interactive CPU frequency governor.

### Added - I/O Schedulers

- Deadline I/O scheduler.

### Added - TCP Congestion Control

- BBR
- Westwood
- HTCP
- Vegas
- Veno
- YeAH
- Illinois

### Added - Network Queue Disciplines

- FQ (Fair Queue)
- FQ-CoDel (Fair Queue Controlled Delay)

### Preserved

- Linux kernel 4.9.337 base.
- Existing BakaSU and SUSFS integration.
- EAS, WALT and SchedTune support.
- Original device DTB.
- Existing CPU frequency limits.
- Existing thermal protection mechanisms.
- SELinux Enforcing.

### Runtime Defaults

- CPU governor: Schedutil.
- I/O scheduler: CFQ.
- TCP congestion control: CUBIC.
- Default network qdisc: pfifo_fast.

### Development Infrastructure

- Created a dedicated v0.2 development branch.
- Created a separate development configuration.
- Created an isolated development build script.
- Added kernel branch validation.
- Preserved pinned source revision checks.
- Validated effective kernel configuration:
  20/20 expected configuration checks passed.
- Successfully compiled and packaged v0.2-dev.
- Verified ZIP, SHA256, kernel image and DTB.

### Source and Packaging Audit

- Prepared exact committed source snapshots.
- Verified 63,185 source files.
- Identified AnyKernel3 upstream reference `41f04bd`.
- Verified all 12 AnyKernel3 reference files.
- Archived upstream and release installer materials.
- Completed 25/25 archive SHA256 checks.
- Completed a limited sensitive-content audit.
- Prepared the v0.2-dev Source Kit with build
  reference materials and installer archives.
- Verified Source Kit integrity and SHA256.
- Standalone archive-based compilation remains unverified.
- Public source availability remains pending.

### Diagnostic Tools

#### H4nY TCP Tester v1.0

- Developed a native ARM64 TCP testing utility.
- Added per-socket congestion-control selection.
- Added transfer integrity verification.
- Added local throughput measurement.
- Verified static binary compatibility on Android.
- Passed functional tests for all nine available
  TCP congestion-control algorithms.

### Testing

- Passed 12 manual device functionality checks.
- Verified Interactive governor activation.
- Compared Schedutil and Interactive residency.
- Verified Deadline scheduler activation.
- Completed CFQ and Deadline sequential I/O tests.
- Verified all nine TCP congestion-control algorithms.
- Verified FQ and FQ-CoDel activation and removal.
- Restored original runtime configuration.
- No new critical issue identified in available logs
  during the short test series.

### Known Issues and Limitations

- Existing ARM64 CPU feature variation warning.
- Long-term stability remains under evaluation.
- Battery efficiency improvements are not established.
- TCP loopback results do not represent LTE performance.
- FQ and FQ-CoDel traffic performance is not established.
- Full source reproducibility and licensing compatibility
  remain under review.

---

## December 24, 2026 - Diagnostics v1.2

- Fixed false-positive Kernel Oops detection.
- Refined MMC I/O error classification.
- Preserved genuine kernel warning detection.
- Passed 15 automated detection tests.
- Validated on Xiaomi Redmi 7.
- No changes to the released kernel binary.

## December 21, 2026 - Build Script Maintenance

- Added support for an approved documentation-only
  kernel revision.
- Preserved strict source revision validation.
- Passed local build environment checks.

## December 20, 2026 - Documentation & Testing

- Identified BakaSU Manager compatibility issues.
- Verified matching Manager APK version and checksum.
- Updated installation and troubleshooting documentation.
- Introduced read-only kernel diagnostics.
- Synchronized GitHub and XDA documentation.

## December 19, 2026 - Public Alpha Release

- Published H4nY Kernel v0.1-alpha.
- Verified release ZIP integrity and SHA256.
- Established dedicated development repositories.

## v0.1-alpha - December 18, 2026

- Introduced H4nY Kernel version naming.
- Removed the Git dirty suffix.
- Compiled with Proton Clang 13.0.0 and LLD 13.0.0.
- Preserved the original device DTB.
- Successfully installed and booted.
- Passed initial hardware and connectivity tests.
- Preserved BakaSU and SUSFS integration.

---

## Planned: v0.3-dev

- OrangeFox Recovery 12.0 compatibility validation.
- Direct ZIP installation testing from internal storage and SD card.
- blu_schedutil governor.
- pwrutilx governor.
- EAS/WALT compatibility evaluation.
- CPU frequency management experiments.
- Controlled performance and efficiency testing.

Planned features are not included in v0.2-dev
and remain subject to compatibility review.
