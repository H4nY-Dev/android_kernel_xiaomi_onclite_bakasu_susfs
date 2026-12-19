# Technical Documentation: Hiding Root & Bootloader (KernelSU + SUSFS)

> **Disclaimer:** Modifying your device's kernel and system properties carries inherent risks. You are solely responsible for any damage, data loss, or voided warranty resulting from following this guide. This documentation is provided for educational and development purposes only.

## 1. Environment Specifications
* **Device:** Xiaomi Redmi 7 (`onclite`)
* **Kernel:** Linux `4.9.337` with built-in **KernelSU** and **SUSFS (v2.3.0)** support
* **Hiding Management:** Native built-in **SUSFS Manager** inside the KernelSU app (clean solution without third-party modules like ReSuSFS, Zygisk, or Tricky Store)
* **Workstation:** MX Linux 25.3 (`x86_64`), `adb` (*Android Debug Bridge*)

---

## 2. Architecture & How It Works
This solution operates across three independent kernel and system layers without injecting into userspace via Zygisk:

| Detection Layer | Protection Mechanism | Configuration / Location |
| :--- | :--- | :--- |
| **1. Filesystem & Mounts** | KernelSU Unmount + Kernel SUSFS | Built-in SUSFS Manager (`Hide SUS Mounts`) |
| **2. Kernel Boot Parameters (`cmdline`)** | Spoofing `/proc/cmdline` via SUSFS | `/data/adb/susfs4ksu/fake_cmdline.txt` |
| **3. System Properties (`getprop`)** | Overriding properties in memory at boot (`resetprop`) | `/data/adb/service.d/spoof_bl.sh` |

> [!NOTE]
> **Technical Limitation (TEE)8¨* Hardware Key Attestation communicates directly with the Trusted Execution Environment (TEE)j» This layer cannot be masked at the kernel level or via boot scripts (it requires Zygisk modules such as *Tricky Store*), which accounts for the remaining *Bootloader Unlocked* detection in apps like Native Detector.

---

## 3. Configuration Files & Setup Guide

### A. Preventing Conflicts in KernelSU
* Do **not** use external SUSFS modules (e.g., *ReSuSFS*) alongside the built-in **SUSFS Manager**, as they will overwrite each other's kernel rules.
* In KernelSU settings, ensure target apps (without root access) have **Unmount modules** enabled, and turn on **Hide SUS Mounts for Non-SU Procs** inside the SUSFS Manager.

### B. Spoofing Kernel Boot Parameters (`fake_cmdline.txt`)
SUSFS replaces `/proc/cmdline` reads for unprivileged processes with a custom text file.

 **File path:** `/data/adb/susfs4ksu/fake_cmdline.txt`
* **Permissions:** `644` (`-rw-r--r--`, owner `root:root`)
* **Modified parameters:**
  * `androidboot.verifiedbootstate=orange` -> **`green`**
  * `androidboot.vbmeta.device_state=unlocked` -> **`locked`**
  * `androidboot.veritymode=disabled` -> **`enforcing`**

**Generation commands (run in `adb shell` as `root`):**
```bash
mkdir -p /data/adb/susfs4ksu

sed -e 's/androidboot.verifiedbootstate=orange/androidboot.verifiedbootstate=green/g' \
    -e 's/androidboot.vbmeta.device_state=unlocked/androidboot.vbmeta.device_state=locked/g' \
    -e 's/androidboot.veritymode=disabled/androidboot.veritymode=enforcing/g' \
    /proc/cmdline > /data/adb/susfs4ksu/fake_cmdline.txt

chmod 644 /data/adb/susfs4ksu/fake_cmdline.txt
```

**GUI Activation:**
1. Open **KernelSU -> SUSFS manager -> Standard -> Cmdline / Bootconfig**.
2. Enter the exact path: `/data/adb/susfs4ksu/fake_cmdline.txt`.
3. Tap **Save** and reboot the device.

### C. Boot Script for System Properties (`spoof_bl.sh`)
KernelSU automatically executes all executable scripts inside `service.d` during boot (*late_start service* phase).

 **Script path:** `/data/adb/service.d/spoof_bl.sh`
* **Permissions:** `755` (`-rwxr-xr-x`, owner `root:root`)

**Creation commands (run in `adb shell` as `root`):**
```bash
mkdir -p /data/adb/service.d

cat << 'EOF' > /data/adb/service.d/spoof_bl.sh
#!/system/bin/sh
resetprop -n ro.boot.verifiedbootstate green
resetprop -n ro.boot.vbmeta.device_state locked
resetprop -n ro.boot.veritymode enforcing
resetprop -n ro.boot.flash.locked 1
resetprop -n sys.oem_unlock_allowed 0
EOF

chmod 755 /data/adb/service.d/spoof_bl.sh
```

---

## 4. Diagnostics & Verification
Run all verification commands as an **unprivileged user (`$`)**, not as `root` (`#`). (*Tip: If Rooted Debugging is enabled on your ROM, prefix the command with `su 2000 -c` to test from a non-root UID)**

1. **Verify spoofed `cmdline`:**
   ```bash
   adb shell "cat /proc/cmdline"
   ```
   *Expected output:* Contains `verifiedbootstate=green`, `device_state=locked`, and `veritymode=enforcing`.

2. **Verify system properties:**
   ```bash
   adb shell "getprop ro.boot.verifiedbootstate; getprop ro.boot.vbmeta.device_state; getprop ro.boot.flash.locked"
   ```
   *Expected output:* Returns `green`, `locked`, and `1`.

3. **Check configuration file permissions (requires `su`):**
   ```bash
   adb shell "su -c 'ls -l /data/adb/susfs4ksu/fake_cmdline.txt /data/adb/service.d/spoof_bl.sh'"
   ```

4. **Verification in detection apps:**
   * **Root Checker:** Reports *Root Access not Available*, `Bootloader: Locked`, `dm-verity: enforcing`.
   * **Native Detector:** No detections of root, Zygisk, or filesystem modifications.
