# H4nY Kernel v0.2-dev - Test Results

Test date: December 26, 2026.

## 1. Test Environment

| Component | Value |
|---|---|
| Device | Xiaomi Redmi 7 (onclite) |
| Platform | Qualcomm Snapdragon 632 |
| ROM | LineageOS 24.0 |
| Android | 17 |
| Kernel | 4.9.337-H4nY-v0.2-dev-ge9588aa25128 |
| SELinux | Enforcing |
| Diagnostics | H4nY Kernel Diagnostics v1.2 |
| TCP utility | H4nY TCP Tester v1.0 |

## 2. Device Functionality

| Test | Result |
|---|---|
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

Manual functionality checks: 12/12 passed.

## 3. CPU Governors

### CPU Policies

| Policy | CPU cores | Minimum | Maximum |
|---|---|---:|---:|
| policy0 | 0-3 | 614.4 MHz | 1804.8 MHz |
| policy4 | 4-7 | 633.6 MHz | 1804.8 MHz |

### Frequency Residency

Idle observation: approximately 120 seconds.

Synthetic workload: two SHA256 workers
running for 60 seconds.

Percentages are calculated from differences
in frequency residency counters.

| Governor / workload | policy0 min | policy0 max | policy4 min | policy4 max |
|---|---:|---:|---:|---:|
| Schedutil idle | 94.16% | 2.23% | 99.58% | 0.32% |
| Schedutil load | 90.61% | 4.41% | 15.01% | 84.57% |
| Interactive idle | 89.90% | 8.61% | 96.31% | 3.61% |
| Interactive load | 85.13% | 14.14% | 9.49% | 90.51% |

Remaining residency belongs to intermediate
CPU frequencies.

### Frequency Transitions

| Test | policy0 | policy4 |
|---|---:|---:|
| Schedutil idle | 286 | 35 |
| Schedutil load | 236 | 60 |
| Interactive idle | 208 | 39 |
| Interactive load | 65 | 30 |

### Battery Temperature Change

| Test | Change |
|---|---:|
| Schedutil idle | -0.2 C |
| Schedutil load | +0.1 C |
| Interactive idle | -0.1 C |
| Interactive load | +0.2 C |

Interactive spent more time at maximum
CPU frequency in these observation windows.

These measurements do not establish energy
efficiency or application performance.

Schedutil and its original tunables were
restored after testing.

Restoration: PASS.

## 4. I/O Schedulers

Sequential storage test using a temporary
256 MiB file on internal storage.

Direct I/O was requested for reads and writes.
Writes included fsync.

| Scheduler | Write time | Write speed | Read time | Read speed |
|---|---:|---:|---:|---:|
| CFQ | 4.155 s | 61.61 MiB/s | 0.989 s | 258.85 MiB/s |
| Deadline | 4.262 s | 60.07 MiB/s | 0.950 s | 269.47 MiB/s |

Deadline compared with CFQ:

- Sequential write: approximately 2.5% slower.
- Sequential read: approximately 4.1% faster.

The results represent single sequential tests,
not a comprehensive storage benchmark.

NOOP was available but not benchmarked.

Original CFQ configuration was restored
on internal storage. SD card settings remained
unchanged.

Restoration: PASS.

## 5. TCP Congestion Control

Utility: H4nY TCP Tester v1.0.

Method: local TCP loopback transfer.

Transfer size: 16 MiB per algorithm.

| Algorithm | Duration | Throughput | Integrity |
|---|---:|---:|---|
| Reno | 0.063879 s | 250.47 MiB/s | PASS |
| CUBIC | 0.047432 s | 337.32 MiB/s | PASS |
| BBR | 0.056146 s | 284.97 MiB/s | PASS |
| Westwood | 0.050533 s | 316.63 MiB/s | PASS |
| HTCP | 0.069752 s | 229.38 MiB/s | PASS |
| Vegas | 0.075687 s | 211.40 MiB/s | PASS |
| Veno | 0.062419 s | 256.33 MiB/s | PASS |
| YeAH | 0.044237 s | 361.69 MiB/s | PASS |
| Illinois | 0.054841 s | 291.75 MiB/s | PASS |

Algorithms passed: 9/9.

Total transferred data: 144 MiB.

All algorithms were selected and verified
on individual test sockets.

Global TCP configuration remained unchanged.

These results demonstrate local functionality
and data integrity, not real-world LTE
or internet performance.

The throughput values must not be interpreted
as a congestion-control performance ranking.

## 6. Network Queue Disciplines

| Queue discipline | Activation | Cleanup |
|---|---|---|
| FQ | PASS | PASS |
| FQ-CoDel | PASS | PASS |

Tests were performed on isolated temporary
network interfaces.

No packets were transferred through these queues.
Traffic latency, congestion and throughput
performance remain untested.

The active hotspot configuration was not modified.

## 7. Final Configuration

| Component | Final state |
|---|---|
| CPU policy0 | Schedutil |
| CPU policy4 | Schedutil |
| Internal storage | CFQ |
| SD card | CFQ |
| TCP congestion control | CUBIC |
| Default qdisc | pfifo_fast |
| SELinux | Enforcing |
| Android boot completed | 1 |

All 17 tracked global network parameters
matched their original baseline values.

Temporary test interfaces and files were removed.

## 8. Final Diagnostics

| Parameter | Result |
|---|---|
| Uptime | 4429.93 seconds |
| Battery temperature | 24.9 C |
| Available memory | 1114732 kB |
| Collected diagnostic sections | 18 |
| Unavailable core sections | 0 |
| Unavailable optional sections | 4 |

No new critical error indicators were identified
in the available diagnostic logs.

A known boot-time ARM64 CPU feature variation
warning remains documented.

An absent marker in a later ring-buffer snapshot
does not demonstrate that the issue is resolved.

## 9. Test Limitations

- A single test device was used.
- The device was connected to external power.
- Background activity and hotspot operation
  could affect measurements.
- CPU residency is not a direct power measurement.
- Per-CPU idle counters do not establish
  whole-device deep sleep.
- Storage benchmarks were not repeated.
- TCP testing used local loopback.
- FQ and FQ-CoDel traffic was not benchmarked.
- Long-term stability remains unverified.
- FBE and individual SUSFS validation remain pending.

## 10. Source and Packaging Validation

A separate technical audit was completed on
December 26, 2026.

| Validation | Result |
|---|---|
| Source snapshot files | 63,185/63,185 PASS |
| Archive filename entries | 67,781 |
| Certificate finding | Verified upstream certificate |
| Selected sensitive content patterns | 0 matches |
| AnyKernel3 reference files | 12/12 PASS |
| Archive SHA256 checks | 25/25 PASS |

AnyKernel3 upstream reference: `41f04bd`.

These results concern source and archive integrity.
They are separate from device functionality tests
and do not establish independent reproducibility,
complete license compliance or OrangeFox compatibility.

## 11. Conclusion

H4nY Kernel v0.2-dev passed the initial targeted
functional validation of the newly enabled features.

Original runtime defaults remain unchanged.

The build is suitable for continued development
testing, but these results do not establish
production-level stability or improved battery life.

Release status: Development Pre-release.

---

**H4nY-Dev**
