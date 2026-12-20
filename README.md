# H4nY Kernel v0.1-alpha | Xiaomi Redmi 7 (onclite)

![Kernel](https://img.shields.io/badge/Linux-4.9.337-blue)
![Android](https://img.shields.io/badge/Android-17-green)
![BakaSU](https://img.shields.io/badge/BakaSU-v4.2.0--rc3-orange)
![SUSFS](https://img.shields.io/badge/SUSFS-v2.3.0-blue)
![Status](https://img.shields.io/badge/Status-Alpha-yellow)

## ⚠️ Disclaimer
* Flashing a custom kernel carries inherent risks. **I am not responsible for bricked devices, dead SD cards, bootloops, or data loss.**
* Always make a full backup of your stock **`boot`** (and `dtbo`) partition in recovery before flashing.

---

## 1. Project Overview
* **Target Device:** Xiaomi Redmi 7 (`onclite` / Qualcomm Snapdragon 632 – `sdm632`)
* **Target OS:** LineageOS 24.0 (Android 17, unofficial build by *hadad*)
* **Base Kernel:** Linux `4.9.337-H4nY-v0.1-alpha-gebd053b6f57e` (non-GKI `arm64` architecture)
* **Integrated Features:**
  * **BakaSU (`v4.2.0-rc3`, build `35309`)** – kernel-level root access manager
  * **SUSFS (`v2.3.0`)** – advanced kernel framework for hiding root, mounts, kallsyms, and SELinux AVC logs (*SUSFS Inline Hook* mode)
* **Build Environment:** MX Linux (`x86_64`)

---

## 2. Tested & Working Status

Tested on Xiaomi Redmi 7 running LineageOS 24.0.

| Component | Status |
|---|---|
| Kernel compilation | PASS |
| Recovery installation | PASS |
| Android startup | PASS |
| SELinux Enforcing | PASS |
| BakaSU Manager recognition | PASS |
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

---

## 3. Credits & Special Thanks
* **Special Thanks to [hadad](https://codeberg.org/hadad/android_kernel_xiaomi_onclite):** Huge thanks for maintaining and providing the Xiaomi Redmi 7 (`onclite`) LineageOS 24.0 device/kernel sources and builds. Without his outstanding work and open-source kernel tree, this project would not have been possible.
* **BakaSU Team ([Baka-SU/BakaSU](https://github.com/Baka-SU/BakaSU)):** Special thanks for developing and maintaining the BakaSU root solution, its native SUSFS inline hook integration, and the BakaSU Manager.
* **simonpunk & wxx9248 ([wxx9248/susfs4ksu](https://github.com/wxx9248/susfs4ksu)):** Special thanks for creating SUSFS, providing the SUSFS patches and hooks, and backporting v2.3.0 to Linux kernel 4.9.
* **tiann & KernelSU Contributors ([tiann/KernelSU](https://github.com/tiann/KernelSU)):** For the foundational KernelSU architecture.
* **kdrag0n ([kdrag0n/proton-clang](https://github.com/kdrag0n/proton-clang)):** For the Proton Clang toolchain.
* **osm0sis ([osm0sis/AnyKernel3](https://github.com/osm0sis/AnyKernel3)):** For the AnyKernel3 flashable zip template.

---

## 4. Repository Contents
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
1. Download the latest flashable ZIP from the **Releases** section.
2. Boot into Lineage Recovery (or TWRP/OrangeFox) and flash via `adb sideload`:
   ```zsh
   adb sideload H4nY-Kernel-v0.1-alpha-ONCLITE.zip
   ```
3. Reboot to system. *(Note: Verify compatibility with the updated ROM before reinstalling this kernel).*

### BakaSU Manager & SUSFS Configuration

> **Full Technical Guide:** For a complete setup without Zygisk or third-party modules (spoofing `cmdline` and bootloader properties), see [Root & Bootloader Hiding Guide](docs/ROOT_HIDING.md).
1. Install **BakaSU Manager v4.2.0-rc3 (build 35309)**, matching the BakaSU revision integrated into H4nY Kernel v0.1-alpha.

   * Architecture: `arm64-v8a`
   * APK: `BakaSU_v4.2.0-rc3_35309-arm64-v8a-release.apk`
   * [Official BakaSU Manager – Build 35309](https://github.com/Baka-SU/BakaSU/actions/runs/49481745458)
   * Select the `Manager-release` artifact.

   **Important:** Newer Manager builds may be incompatible and display a "Kernel update required" warning.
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

## 8. Building from Source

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

Public source availability is pending.

### Tested Source Revisions

| Component | Commit |
|---|---|
| Kernel upstream | `6b32016a25077005a7f5a5b963ef4361ea0af29f` |
| H4nY Kernel | `ebd053b6f57ea7adf20d8350fade3df1a2a44aad` |
| BakaSU upstream | `963810b7a14406599ced98b8d64107921b01a951` |
| Local BakaSU | `ee8619b65397739d7b60036d3143731d5a32816c` |
| Proton Clang | `9fb011b183fe7e69b04b873ef6533b4b077e3c5e` |

The exact upstream AnyKernel3 revision is unknown.

---

## 9. Changelog

### v0.1-alpha - December 18, 2026

- Introduced H4nY Kernel version naming.
- Removed the Git dirty suffix.
- Compiled using Proton Clang 13.0.0 and LLD 13.0.0.
- Preserved the original device DTB.
- Successfully installed and booted.
- Passed initial hardware and connectivity tests.
- Updated build script and documentation.
- No intentional functional kernel changes.

---

## 10. Release Checksum

**File:** `H4nY-Kernel-v0.1-alpha-ONCLITE.zip`

**SHA256:**

```text
419f100cdcff047e3a825418cc616c34f8a1f5b737c42f855291593dbf8df36e
```

---

## 11. Project Status

**ALPHA - WORKING / TESTING**

Independent and unofficial development project.

Long-term stability testing is ongoing.

Let's keep the Xiaomi Redmi 7 alive!
