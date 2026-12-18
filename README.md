# Custom Kernel with BakaSU & SUSFS v2.3.0 for Xiaomi Redmi 7 (`onclite`)

![Kernel](https://shields.io)
![Android](https://shields.io)
![BakaSU](https://shields.io)
![SUSFS](https://shields.io)

## ⚠️ Disclaimer
* Flashing a custom kernel carries inherent risks. **I am not responsible for bricked devices, dead SD cards, bootloops, or data loss.**
* Always make a full backup of your stock **`boot`** (and `dtbo`) partition in recovery before flashing.

---

## 1. Project Overview
* **Target Device:** Xiaomi Redmi 7 (`onclite` / Qualcomm Snapdragon 632 – `sdm632`)
* **Target OS:** LineageOS 24.0 (Android 17, unofficial build by *hadad*)
* **Base Kernel:** Linux `4.9.337-perf` (non-GKI `arm64` architecture)
* **Integrated Features:**
  * **BakaSU (`v4.2.0-rc3`, build `35309`)** – kernel-level root access manager
  * **SUSFS (`v2.3.0`)** – advanced kernel framework for hiding root, mounts, kallsyms, and SELinux AVC logs (*SUSFS Inline Hook* mode)
* **Build Environment:** MX Linux (`x86_64`)

---

## 2. Tested & Working Status
* ✅ **Boot & FBE Encryption:** Boots cleanly with `/data` encryption intact (via AnyKernel3 header preservation)
* ✅ **Hardware & Connectivity:** Built-in `prima` Wi-Fi driver, Bluetooth, Audio, Sensors, Camera
* ✅ **Security:** SELinux remains in `Enforcing` mode
* ✅ **Root & Hiding:** BakaSU Manager (`Working / Built-in`) + all 9 SUSFS v2.3.0 features active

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
* `build.sh` – automated build script for easy recompilation when upstream kernel or BakaSU updates are released
* **Releases:** Pre-built flashable ZIP `LOS24-onclite-BakaSU-SUSFS-v2.3.0-Proton.zip`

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
   adb sideload LOS24-onclite-BakaSU-SUSFS-v2.3.0-Proton.zip
   ```
3. Reboot to system. *(Note: Re-flash this ZIP after every ROM OTA/sideload update before booting back into Android).*

### BakaSU Manager & SUSFS Configuration
1. Install **BakaSU Manager** (`Manager-release` build via [nightly.link](https://nightly.link) or directly from [Baka-SU/BakaSU Actions](https://github.com/Baka-SU/BakaSU/actions)).
2. Open **SuSFS Configuration**:
   * Keep the built-in **SUSFS manager** enabled (do not install third-party `susfs4ksu-module`).
   * Under the **Standard** tab, enable: *Hide SUS mounts for non-su processes*, *Hide KSU & SUSFS symbols*, *Spoof AVC log*, and *Spoof /proc/cmdline*.
3. In **App Profile**, keep *Umount modules by default* enabled.
4. Under **Modules**, install a **Metamodule** first ([meta-overlayfs.zip](https://github.com/tiann/KernelSU/releases) or [meta-magicmount](https://github.com/7a72/meta-magicmount/releases)), followed by Zygisk and Play Integrity modules ([Zygisk Next](https://github.com/Dr-TSNG/ZygiskNext/releases) / [ReZygisk](https://github.com/PerformanC/ReZygisk/releases), [TrickyStore](https://github.com/5ec1cff/TrickyStore/releases), [PlayIntegrityFork](https://github.com/osm0sis/PlayIntegrityFork/releases)).

---

## 8. Building from Source (`build.sh`)
To automatically fetch updates, apply patches, compile the kernel, and generate a new AnyKernel3 ZIP on a Linux host:
```zsh
chmod +x build.sh
./build.sh
```
