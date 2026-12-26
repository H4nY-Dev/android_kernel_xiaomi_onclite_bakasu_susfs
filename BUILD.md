# H4nY Kernel v0.2-dev - Build Documentation

## 1. Build Overview

| Component | Value |
|---|---|
| Project | H4nY Kernel |
| Version | v0.2-dev |
| Device | Xiaomi Redmi 7 (onclite) |
| Architecture | ARM64 / Non-GKI |
| Linux kernel | 4.9.337 |
| Target ROM | LineageOS 24.0 |
| Target Android | 17 |
| Build date | December 25, 2026 |
| Build host | MX Linux 25.3 x86_64 |
| Compiler | Proton Clang 13.0.0 |
| Linker | LLD 13.0.0 |
| Host GCC | 14.2.0 |
| Host binutils | 2.44 |
| Packaging | AnyKernel3 (`41f04bd`) |

## 2. Source Revisions

### Kernel

Upstream repository:

https://codeberg.org/hadad/android_kernel_xiaomi_onclite

Upstream branch:

lineage-24.0

Upstream revision:

6b32016a25077005a7f5a5b963ef4361ea0af29f

H4nY development repository:

https://github.com/H4nY-Dev/android_kernel_xiaomi_onclite

Development branch:

h4ny/v0.2-development

Build source revision:

e9588aa2512897addd488606eace02af8e2d153e

### BakaSU

Upstream repository:

https://github.com/Baka-SU/BakaSU

Upstream revision:

963810b7a14406599ced98b8d64107921b01a951

H4nY development repository:

https://github.com/H4nY-Dev/BakaSU

Local source revision:

ee8619b65397739d7b60036d3143731d5a32816c

### SUSFS

Reference repository:

https://github.com/wxx9248/susfs4ksu

Reference branch:

kernel-4.9-v2

Reference revision:

71345ded5af28f55d76ebcdc7a9df9cea56111e1

### Proton Clang

Repository:

https://github.com/kdrag0n/proton-clang

Toolchain revision:

9fb011b183fe7e69b04b873ef6533b4b077e3c5e

LLVM revision:

b4fd512c36ca344a3ff69350219e8b0a67e9472a

### AnyKernel3

Repository:

https://github.com/osm0sis/AnyKernel3

Verified upstream reference revision:

41f04bdb4ee30a44e429c2c1131d5e8bb32b15f1

Upstream commit date: October 27, 2026.

All 12 selected reference files matched the
corresponding upstream Git blobs.

Bundled tool versions include:

- BusyBox 1.36.1.
- Magisk utilities v31.1 (31100) beta.

The upstream snapshot and the actual release
installer materials were archived separately.
The installer-materials archive excludes the
compiled kernel image.

These checks establish reference-file identity,
not complete bundled-tool source provenance.

## 3. Development Workspace

The build uses a prepared local workspace.

    KERNEL_DEV/
      kernel/
      bakasu/
      susfs/
      proton-clang/
      anykernel/
      github_release/
      development/
        v0.2/
          release-draft/
          onclite_h4ny_v0.2-dev.config

The development build is isolated from the
original v0.1-alpha release artifacts.

## 4. Kernel Configuration

Configuration file:

onclite_h4ny_v0.2-dev.config

SHA256:

fcd3f42f65bd097c3e06105effce33bb0b80e0af4858caca6c4493db0952d398

The configuration was normalized using olddefconfig.

The resulting build configuration matched
the normalized development configuration.

Effective configuration validation:

20/20 expected checks passed.

### Newly Enabled Configuration Options

    CONFIG_CPU_FREQ_GOV_INTERACTIVE=y
    CONFIG_IOSCHED_DEADLINE=y
    CONFIG_TCP_CONG_ADVANCED=y
    CONFIG_TCP_CONG_BBR=y
    CONFIG_TCP_CONG_WESTWOOD=y
    CONFIG_TCP_CONG_HTCP=y
    CONFIG_TCP_CONG_VEGAS=y
    CONFIG_TCP_CONG_VENO=y
    CONFIG_TCP_CONG_YEAH=y
    CONFIG_TCP_CONG_ILLINOIS=y
    CONFIG_NET_SCH_FQ=y
    CONFIG_NET_SCH_FQ_CODEL=y

TCP_CONG_ADVANCED is a supporting configuration
option rather than a separate runtime feature.

Eleven additional selectable runtime features
were introduced.

### Kernel Version Configuration

    CONFIG_LOCALVERSION="-H4nY-v0.2-dev"
    CONFIG_LOCALVERSION_AUTO=y

Expected kernel release:

4.9.337-H4nY-v0.2-dev-ge9588aa25128

## 5. Build Workflow

The dedicated development build script provides:

- Source revision validation.
- Development branch validation.
- Required tool verification.
- Configuration validation.
- Source integration checks.
- Unique build output directories.
- Non-destructive artifact handling.
- Kernel image packaging.
- ZIP integrity verification.
- SHA256 checksum generation.

The script does not automatically reset,
update or patch source repositories.

The original build completed successfully.

A subsequent environment preflight also passed.

The preflight is not a substitute for an
independent complete rebuild.

The exact development script and invocation
must accompany the corresponding source package.

## 6. Device Tree

The original device DTB was preserved.

DTB SHA256:

8b83d05ce5a59b9182b8eca0d2de3fbd9c91e298e524c265f11b52f702dcda0e

The packaged DTB matched the original
DTB byte-for-byte.

## 7. Build Artifacts

| Artifact | Approximate size |
|---|---:|
| Effective kernel configuration | 134 KiB |
| vmlinux | 305 MiB |
| System.map | 5.6 MiB |
| Image | 41 MiB |
| Image.gz | 17 MiB |
| Flashable ZIP | 21 MiB |

Uncompressed kernel Image size:

42406400 bytes.

## 8. Release Package

Filename:

H4nY-Kernel-v0.2-dev-ONCLITE-20261225-133141.zip

SHA256:

a15fc146152cc9750a313f02b4b8b9714e341e6ec51f960af58fab18e3182d77

### Package Validation

| Check | Result |
|---|---|
| Kernel compilation | PASS |
| Effective configuration match | PASS |
| Kernel release identification | PASS |
| Gzip integrity | PASS |
| Original DTB match | PASS |
| ZIP integrity | PASS |
| SHA256 verification | PASS |
| Device installation | PASS |
| Android startup | PASS |
| SELinux Enforcing | PASS |

## 9. Reproducibility Status

The development build was successfully compiled,
packaged, installed and tested locally.

Source revisions and build artifacts have been
recorded and archived.

Independent build reproducibility has not
yet been established.

The H4nY kernel and BakaSU development
repositories remain private.

Exact committed snapshots of the kernel,
BakaSU and SUSFS repositories were archived.

| Source audit | Result |
|---|---|
| Source files verified | 63,185/63,185 |
| Exact Git blob matches | 63,184 |
| Verified CRLF conversion | 1 |
| Archive entries reviewed by filename | 67,781 |
| Selected sensitive content patterns | 0 matches |
| AnyKernel3 reference files | 12/12 PASS |
| Final archive SHA256 checks | 25/25 PASS |

The single CRLF conversion was verified against
the repository's line-ending attributes.

The original development build script requires
Git metadata and the expected workspace layout.
Plain source archives alone are not sufficient
to execute the original script unchanged.

The v0.2-dev Source Kit contains the committed
source snapshots, original build script, kernel
configuration, DTB, installer materials, build
metadata and SHA256 manifests.

Complete corresponding sources, bundled-tool
source provenance and public source availability
remain unverified.

## 10. Licensing and Distribution

The Linux kernel is licensed under GPL-2.0-only,
unless explicitly stated otherwise in individual files.

Compatibility of incorporated third-party
licenses remains under review.

Outstanding items include:

- SUSFS licensing compatibility.
- AnyKernel3 bundled-tool redistribution requirements.
- Complete corresponding source availability.

Public distribution of v0.2-dev remains pending
resolution of these requirements.

## 11. Build Status

- Local compilation: PASS.
- Local packaging: PASS.
- Initial device validation: PASS.
- Independent reproducibility: NOT VERIFIED.
- Public distribution clearance: PENDING.

---

**H4nY-Dev**
