# H4nY Kernel | Xiaomi Redmi 7 (onclite)

![Kernel](https://img.shields.io/badge/Linux-4.9.337-blue)
![Android](https://img.shields.io/badge/Android-17-green)
![BakaSU](https://img.shields.io/badge/BakaSU-v4.2.0--rc3-orange)
![SUSFS](https://img.shields.io/badge/SUSFS-v2.3.0-blue)
![Status](https://img.shields.io/badge/Status-Development-yellow)

## Current Release

**H4nY Kernel v0.2-dev | Public Development Pre-release**

Released: December 26, 2026.

Kernel: `4.9.337-H4nY-v0.2-dev-ge9588aa25128`

- Interactive CPU governor.
- Deadline I/O scheduler.
- Seven additional TCP congestion-control algorithms.
- FQ and FQ-CoDel queue disciplines.
- Original runtime defaults retained.
- Initial functional testing completed.

[Download v0.2-dev](https://github.com/H4nY-Dev/android_kernel_xiaomi_onclite_bakasu_susfs/releases/tag/v0.2-dev)

[Previous release: v0.1-alpha](https://github.com/H4nY-Dev/android_kernel_xiaomi_onclite_bakasu_susfs/releases/tag/v0.1-alpha)

[Full changelog](CHANGELOG.md)

Long-term stability and battery efficiency remain under evaluation.

---

## XDA Community & Support

| Section | Link |
|---|---|
| Project overview and installation | [Post #1](https://xdaforums.com/t/4813510/#post-90866511) |
| Changelog and development updates | [Post #2](https://xdaforums.com/t/4813510/#post-90866513) |
| Screenshots | [Post #3](https://xdaforums.com/t/4813510/#post-90866517) |
| FAQ and troubleshooting | [Post #4](https://xdaforums.com/t/4813510/#post-90869067) |

For the original ROM, visit [hadad's LineageOS 24.0 development thread](https://xdaforums.com/t/4794009/).

---

## ⚠️ Disclaimer
* Flashing a custom kernel carries inherent risks. **I am not responsible for bricked devices, dead SD cards, bootloops, or data loss.**
* Always make a full backup of your stock **`boot`** (and `dtbo`) partition in recovery before flashing.

---

## 1. Project Overview — Original Alpha Reference
* **Target Device:** Xiaomi Redmi 7 (`onclite` / Qualcomm Snapdragon 632 – `sdm632`)
* **Target OS:** LineageOS 24.0 (Android 17, unofficial build by *hadad*)
* **Kernel Release:** Linux `4.9.337-H4nY-v0.1-alpha-gebd053b6f57e` (non-GKI `arm64` architecture)
* **Integrated Features:**
  * **BakaSU (`v4.2.0-rc3`, build `35309`)** – kernel-level root access manager
  * **SUSFS (`v2.3.0`)** – advanced kernel framework for hiding root, mounts, kallsyms, and SELinux AVC logs (*SUSFS Inline Hook* mode)
* **Build Environment:** MX Linux (`x86_64`)

---

## 2. Tested & Working Status — Alpha Reference

Tested on Xiaomi Redmi 7 running LineageOS 24.0.

Observed Android build display ID: `CP2A.260605.016 release-keys`.
This is not an exact ROM package identifier.

| Component | Status |
|---|---|
| Kernel compilation | PASS |
| Lineage Recovery installation | PASS |
| Android startup | PASS |
| SELinux Enforcing | PASS |
| Initial BakaSU Manager recognition | PASS |
| Wi-Fi and internet | PASS |
| Mobile network and data | PASS |
| Bluetooth | PASS |
| Camera | PASS |
| Audio and speaker | PASS |
| Internal storage access | PASS |
| System responsiveness | PASS |

### Ongoing Testing

- Long-term stability
- Battery consumption
- Deep sleep
- Sensors
- Individual SUSFS features
- FBE verification
- Root access verification after ROM reinstallation
- Reboot and shutdown reliability

---

### Diagnostic Tools

H4nY Kernel Diagnostics v1.2 is available for testers.

- [Diagnostic script](tools/h4ny-kernel-diagnostics.sh)
- [Documentation and usage](docs/DIAGNOSTICS.md)

The tool collects read-only diagnostic information and generates local, timestamped reports.

---

## 3. Credits & Special Thanks
* **Special Thanks to [hadad](https://codeberg.org/hadad/android_kernel_xiaomi_onclite):** Huge thanks for maintaining and providing the Xiaomi Redmi 7 (`onclite`) LineageOS 24.0 device/kernel sources and builds. Without his outstanding work and open-source kernel tree, this project would not have been possible.
* **Special Thanks to [Dhina17](https://github.com/Dhina17):** Huge thanks for his contributions to the Xiaomi Redmi 7 (`onclite`), official LineageOS 17.1–21 support, kernel development, and device sources.
* **BakaSU Team ([Baka-SU/BakaSU](https://github.com/Baka-SU/BakaSU)):** Special thanks for developing and maintaining the BakaSU root solution, its native SUSFS inline hook integration, and the BakaSU Manager.
* **simonpunk & wxx9248 ([wxx9248/susfs4ksu](https://github.com/wxx9248/susfs4ksu)):** Special thanks for creating SUSFS, providing the SUSFS patches and hooks, and backporting v2.3.0 to Linux kernel 4.9.
* **tiann & KernelSU Contributors ([tiann/KernelSU](https://github.com/tiann/KernelSU)):** For the foundational KernelSU architecture.
* **kdrag0n ([kdrag0n/proton-clang](https://github.com/kdrag0n/proton-clang)):** For the Proton Clang toolchain.
* **osm0sis ([osm0sis/AnyKernel3](https://github.com/osm0sis/AnyKernel3)):** For the AnyKernel3 flashable zip template.

---

## 4. Repository Contents

* `tools/h4ny-kernel-diagnostics.sh` - read-only diagnostic utility v1.2
* `docs/DIAGNOSTICS.md` - diagnostic tool documentation
* `README.md` – project documentation, installation guide, and build instructions
* `LICENSE` – GNU General Public License v2.0 (inherited from Linux kernel)
* `0001-onclite-susfs-v2.3.0-and-bakasu-compat.patch` – complete kernel patch integrating SUSFS v2.3.0 and fixing compatibility with `statx`, SELinux, BPF, and Clang
* `0002-bakasu-selinux-hide-cast.patch` – type-cast fix for BakaSU (`selinux_hide_auto.c`)
* `onclite_bakasu_susfs.config` – final kernel `.config` derived from the stock ROM kernel configuration
* `orig_dtb_blob.bin` – original DTB blob extracted from the stock `boot.img` for `onclite`
* `build.sh` – local build script with pinned source revision checks and non-destructive output handling
* **Releases:** Pre-built flashable ZIP `H4nY-Kernel-v0.1-alpha-ONCLITE.zip`

---

## 5. Technical Modifications & Fixes
* **Modern `statx` & SELinux Adaptation:** The base kernel includes backports of the `statx` syscall (`vfs_statx_fd`, `vfs_statx`) and updated SELinux structures (`struct selinux_state`). SUSFS hooks in `fs/stat.c` and `security/selinux/avc.c` were adapted accordingly.
* **Clang & BakaSU Compatibility:** Added missing `__annotate_jump_table` and `barrier_nospec()` macros to `compiler-clang.h`, a `bpf_jit_blinding_enabled()` fallback to `filter.h`, and stub functions (`susfs_parse_sus_path_app_strings()` and `susfs_add_sus_avd_allowed_by_type()`) to `fs/susfs.c`.
* **Hardware Configuration & FBE Encryption:** Used the extracted stock kernel configuration (including the built-in `prima` Wi-Fi driver) alongside `orig_dtb_blob.bin`. Packaged via **AnyKernel3** (`magiskboot`) to preserve original `os_patch_level` headers required for `/data` FBE decryption.

---

## 6. Added Kernel Configuration (`.config`)
The following options were enabled on top of the stock configuration:

```kconfig
CONFIG_KSU=y
CONFIG_KSU_SUSFS=y
CONFIG_KSU_SUSFS_SUS_PATH=y
CONFIG_KSU_SUSFS_SUS_MOUNT=y
CONFIG_KSU_SUSFS_SUS_KSTAT=y
CONFIG_KSU_SUSFS_SPOOF_UNAME=y
CONFIG_KSU_SUSFS_ENABLE_LOG=y
CONFIG_KSU_SUSFS_HIDE_KSU_SUSFS_SYMBOLS=y
CONFIG_KSU_SUSFS_SPOOF_CMDLINE_OR_BOOTCONFIG=y
CONFIG_KSU_SUSFS_OPEN_REDIRECT=y
CONFIG_KSU_SUSFS_SUS_MAP=y
# CONFIG_KSU_SUSFS_PRIORITY_UID_FILTER is not set
CONFIG_OVERLAY_FS=y
```

---

## 7. Installation & Recommended Setup

### Flashing the Kernel (Recovery)

The commands below document the original v0.1-alpha installation workflow. For v0.2-dev, see the [current installation documentation](https://xdaforums.com/t/4813510/#post-90866511).

**Tested recovery:** Lineage Recovery.

ADB sideload was also successfully tested with v0.1-alpha using OrangeFox Recovery. Direct ZIP installation in OrangeFox remains unverified. TWRP compatibility has not been verified.

1. Download the flashable ZIP from [GitHub Releases](https://github.com/H4nY-Dev/android_kernel_xiaomi_onclite_bakasu_susfs/releases/tag/v0.1-alpha). Verify its SHA256 checksum before installation.
2. Boot into Lineage Recovery and flash via `adb sideload`:
   ```zsh
   adb sideload H4nY-Kernel-v0.1-alpha-ONCLITE.zip
   ```
3. Reboot to system. *(Note: Verify compatibility with the updated ROM before reinstalling this kernel).*

**Post-installation verification:**

- Kernel release: `4.9.337-H4nY-v0.1-alpha-gebd053b6f57e`
- Android boot completed: `1`
- SELinux: `Enforcing`

### BakaSU Manager & SUSFS Configuration

> **Full Technical Guide:** For a complete setup without Zygisk or third-party modules (spoofing `cmdline` and bootloader properties), see [Root & Bootloader Hiding Guide](docs/ROOT_HIDING.md).
1. Install **BakaSU Manager v4.2.0-rc3 (build 35309)**, matching the BakaSU revision integrated into H4nY Kernel v0.1-alpha.

   * Architecture: `arm64-v8a`
   * APK: `BakaSU_v4.2.0-rc3_35309-arm64-v8a-release.apk`
   * SHA256: `bb3cf8cd3b9ffad000143c87f521074d675672ba0c803c444c50262e26c2fd69`
   * [Official BakaSU Manager – Build 35309](https://github.com/Baka-SU/BakaSU/actions/runs/49481745458)
   * Select the `Manager-release` artifact.

   **Important:** Newer Manager builds may be incompatible and display a "Kernel update required" warning.

   This warning was observed after ROM reinstallation, even though H4nY Kernel was still running. Check Manager compatibility before assuming a kernel failure.
2. Open **SuSFS Configuration**:
   * Keep the built-in **SUSFS manager** enabled (do not install third-party `susfs4ksu-module`).
   * Under the **Standard** tab, enable: *Hide SUS mounts for non-su processes*, *Hide KSU & SUSFS symbols*, *Spoof AVC log*, and *Spoof /proc/cmdline*.
3. In **App Profile**, keep *Umount modules by default* enabled.
4. **External modules are optional.** No additional modules are required for basic BakaSU and SUSFS functionality.

#### Optional Third-Party Modules

- The recommended baseline is the native BakaSU + SUSFS configuration.
- Install additional modules only when needed for specific functionality.
- Third-party module compatibility is not guaranteed.
- Google Play Integrity and hardware-backed attestation are not guaranteed to pass.

---

## 8. Building from Source — Alpha Reference

The build script requires a prepared local workspace:

```text
workspace/
  github_release/
  kernel/
  bakasu/
  proton-clang/
  anykernel/
```

### Environment Check

```bash
bash build.sh --check
```

### Build

```bash
bash build.sh
```

The script verifies source revisions and required tools.
It does not automatically download, update, reset,
or patch source repositories.

Preflight checks passed successfully.

The build script accepts two approved kernel revisions:

- `ebd053b6f57e` - original v0.1-alpha release source.
- `e9588aa25128` - documentation-only update.

All other kernel revisions are rejected.
The BakaSU and Proton Clang revisions remain pinned.

Environment checks passed on the updated revision.
A complete build using the updated script is pending.

The exact local source commits are not yet publicly
available. Full build reproducibility is not established.

### H4nY Development Repositories

| Component | Repository | Visibility |
|---|---|---|
| H4nY Kernel | [Source repository](https://github.com/H4nY-Dev/android_kernel_xiaomi_onclite) | Private |
| BakaSU | [Source repository](https://github.com/H4nY-Dev/BakaSU) | Private |

These repositories are intended to preserve the exact
development history and source revisions.

Verified v0.2-dev source snapshots and build reference materials are available in the [Source Kit](https://github.com/H4nY-Dev/android_kernel_xiaomi_onclite_bakasu_susfs/releases/tag/v0.2-dev).

### Release Source Revisions — v0.1-alpha

| Component | Commit |
|---|---|
| Kernel upstream | `6b32016a25077005a7f5a5b963ef4361ea0af29f` |
| H4nY Kernel | `ebd053b6f57ea7adf20d8350fade3df1a2a44aad` |
| BakaSU upstream | `963810b7a14406599ced98b8d64107921b01a951` |
| Local BakaSU | `ee8619b65397739d7b60036d3143731d5a32816c` |
| SUSFS upstream | `71345ded5af28f55d76ebcdc7a9df9cea56111e1` |
| Proton Clang | `9fb011b183fe7e69b04b873ef6533b4b077e3c5e` |

The exact upstream AnyKernel3 revision is unknown.

These revisions identify the sources used for v0.1-alpha. Subsequent documentation-only commits do not change the released kernel binary.

---

## 9. Changelog

The complete development history is maintained separately.

- [Full Changelog](CHANGELOG.md)
- [GitHub Releases](https://github.com/H4nY-Dev/android_kernel_xiaomi_onclite_bakasu_susfs/releases)
- [XDA Changelog](https://xdaforums.com/t/4813510/#post-90866513)

---

## 10. Release Checksums

### v0.2-dev — Current Development Release

File: `H4nY-Kernel-v0.2-dev-ONCLITE.zip`

SHA256:

`a15fc146152cc9750a313f02b4b8b9714e341e6ec51f960af58fab18e3182d77`

### v0.2-dev Source Kit

File: `H4nY-Kernel-v0.2-dev-Source-Kit.tar.zst`

SHA256:

`ef01dd5f9b0ec037fcfef8bdd8f9d4620fa3db572af949d002010c4c6d0a81af`

### v0.1-alpha — Previous Release

File: `H4nY-Kernel-v0.1-alpha-ONCLITE.zip`

SHA256:

`419f100cdcff047e3a825418cc616c34f8a1f5b737c42f855291593dbf8df36e`

[Release assets and SHA256 manifests](https://github.com/H4nY-Dev/android_kernel_xiaomi_onclite_bakasu_susfs/releases)

---

## 11. Project Status

**PUBLIC DEVELOPMENT TESTING**

| Version | Status |
|---|---|
| v0.1-alpha | Previous public release |
| v0.2-dev | Current public development pre-release |
| v0.3-dev | Planned development |

Independent and unofficial development project.

Long-term stability, performance and battery efficiency
remain under evaluation.

**Let's keep the Xiaomi Redmi 7 alive!**
