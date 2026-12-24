# H4nY Kernel Diagnostics v1.2

A privacy-conscious, read-only diagnostic tool for H4nY Kernel testing.

## Supported Environment

- Xiaomi Redmi 7 (onclite)
- LineageOS 24.0 / Android 17
- H4nY Kernel 4.9.337
- MX Linux / compatible Linux distributions
- Bash, Python 3 and ADB

## Features

- Kernel version and Android boot status
- SELinux status
- Battery and memory statistics
- Storage capacity
- System and kernel error counters
- Suspend and wakeup statistics
- CPU frequency and idle statistics
- Thermal diagnostics
- Timestamped local reports

## Privacy

Raw system logs and identifying names are omitted.
Reports are stored locally and are not uploaded automatically.

Always review reports before sharing them publicly.

## Usage

Run the following commands from the repository root.

### Standard mode (no root required)

```bash
bash tools/h4ny-kernel-diagnostics.sh
```

### Extended diagnostics (authorized root required)

```bash
bash tools/h4ny-kernel-diagnostics.sh --root
```

Root authorization is handled by the device manager.

### Output

Reports are saved locally under:

`diagnostics/h4ny-<timestamp>-<suffix>/report.txt`

## Limitations

- Some sections may be unavailable due to Android permissions.
- Battery statistics depend on the Android output format.
- CPU idle counters do not directly measure whole-device deep sleep.
- Error counters are indicators, not confirmed incidents.
- USB connections may affect standby measurements.

The script does not modify phone settings, kernel parameters or logs.

## Changelog

### v1.2 - December 24, 2026

- Fixed false-positive Oops matches in debug messages.
- Excluded known informational MMC timeout messages.
- Preserved genuine error and warning detection.
- Passed all 15 automated detection tests.
- Validated with a complete read-only device diagnostic.

The changes affect diagnostic classification only.
The kernel and device configuration remain unchanged.
Error counters remain indicators rather than confirmed incidents.

### v1.1

- Initial documented diagnostic utility.
- Standard and authorized root diagnostic modes.
- Privacy-conscious local reports.
