#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# Automated build script for Xiaomi Redmi 7 (onclite) - LineageOS 24
# BakaSU + SUSFS v2.3.0 (Proton Clang 13)
# ==============================================================================

PATCH_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
WORK_DIR="$(dirname -- "$PATCH_DIR")"
KERNEL_DIR="$WORK_DIR/kernel"
BAKASU_DIR="$WORK_DIR/bakasu"
CLANG_DIR="$WORK_DIR/proton-clang"
AK3_DIR="$WORK_DIR/anykernel"
OUT_DIR=""

DATE_TAG=$(date +"%Y%m%d-%H%M%S")
OUTPUT_ZIP="$WORK_DIR/H4nY-Kernel-v0.1-alpha-ONCLITE-$DATE_TAG.zip"

echo "=== Checking local build environment ==="

for dir in "$KERNEL_DIR" "$BAKASU_DIR" "$CLANG_DIR" "$AK3_DIR"; do
    if [ ! -d "$dir" ]; then
        echo "ERROR: Missing directory: $dir"
        exit 1
    fi
done

for repo in "$KERNEL_DIR" "$BAKASU_DIR"; do
    if [ -n "$(git -C "$repo" status --porcelain)" ]; then
        echo "ERROR: Uncommitted changes in $repo"
        exit 1
    fi
done

echo "=== Verifying source revisions ==="

check_revision() {
    local repo="$1"
    local actual expected
    shift

    actual="$(git -C "$repo" rev-parse HEAD)"

    for expected in "$@"; do
        if [ "$actual" = "$expected" ]; then
            echo "OK: $(basename "$repo") - $actual"
            return 0
        fi
    done

    echo "ERROR: Unexpected revision in $repo"
    echo "Allowed revisions: $*"
    echo "Actual: $actual"
    exit 1
}

check_revision "$KERNEL_DIR" "ebd053b6f57ea7adf20d8350fade3df1a2a44aad" "e9588aa2512897addd488606eace02af8e2d153e"
check_revision "$BAKASU_DIR" "ee8619b65397739d7b60036d3143731d5a32816c"
check_revision "$CLANG_DIR" "9fb011b183fe7e69b04b873ef6533b4b077e3c5e"

echo "=== Checking required tools ==="

for tool in git make zip unzip gzip sha256sum aarch64-linux-gnu-gcc arm-linux-gnueabi-gcc; do
    command -v "$tool" >/dev/null || {
        echo "ERROR: Missing tool: $tool"
        exit 1
    }
done

echo "=== Checking source link and build files ==="

if [ "$(readlink -f "$KERNEL_DIR/drivers/kernelsu")" != "$(readlink -f "$BAKASU_DIR/kernel")" ]; then
    echo "ERROR: Invalid source symlink"
    exit 1
fi

"$CLANG_DIR/bin/clang" --version | head -3
"$CLANG_DIR/bin/ld.lld" --version

test -s "$PATCH_DIR/onclite_bakasu_susfs.config"

printf '%s  %s\n'     "8b83d05ce5a59b9182b8eca0d2de3fbd9c91e298e524c265f11b52f702dcda0e"     "$PATCH_DIR/orig_dtb_blob.bin" | sha256sum -c -

if [ "${1:-}" = "--check" ]; then
    echo "SUCCESS: Local environment checks passed."
    exit 0
fi

if [ "$#" -ne 0 ]; then
    echo "Usage: $0 [--check]"
    exit 1
fi

echo "=== Preparing kernel configuration ==="
OUT_DIR="$(mktemp -d "$WORK_DIR/out-h4ny-v0.1-alpha.XXXXXX")"
cp "$PATCH_DIR/onclite_bakasu_susfs.config" "$OUT_DIR/.config"

export PATH="$CLANG_DIR/bin:/usr/bin:$PATH"
make -C "$KERNEL_DIR" O="$OUT_DIR" ARCH=arm64 CC=clang olddefconfig

echo "=== Compiling kernel ==="
make -C "$KERNEL_DIR" -j"$(nproc)" O="$OUT_DIR" \
  ARCH=arm64 \
  CC=clang \
  LD=ld.lld \
  AR=llvm-ar \
  NM=llvm-nm \
  OBJCOPY=llvm-objcopy \
  OBJDUMP=llvm-objdump \
  STRIP=llvm-strip \
  CROSS_COMPILE=aarch64-linux-gnu- \
  CROSS_COMPILE_ARM32=arm-linux-gnueabi- \
  KCFLAGS="-Wno-incompatible-function-pointer-types" \
  Image.gz

echo "=== Creating AnyKernel3 ZIP ==="
if [ ! -f "$PATCH_DIR/orig_dtb_blob.bin" ]; then
    echo "ERROR: Missing file $PATCH_DIR/orig_dtb_blob.bin"
    exit 1
fi

PACKAGE_DIR="$(mktemp -d "$WORK_DIR/package-v0.1-alpha.XXXXXX")"

cp -a "$AK3_DIR/." "$PACKAGE_DIR/"

cat "$OUT_DIR/arch/arm64/boot/Image.gz"     "$PATCH_DIR/orig_dtb_blob.bin"     > "$PACKAGE_DIR/Image.gz-dtb"

sed -i 's/^kernel.string=.*/kernel.string=H4nY Kernel v0.1-alpha for ONCLITE/'     "$PACKAGE_DIR/anykernel.sh"

if [ -e "$OUTPUT_ZIP" ]; then
    echo "ERROR: Output ZIP already exists"
    exit 1
fi

cd "$PACKAGE_DIR"

zip -r9 "$OUTPUT_ZIP" anykernel.sh Image.gz-dtb LICENSE     META-INF modules patch ramdisk tools     -x '*placeholder'

unzip -tq "$OUTPUT_ZIP"
sha256sum "$OUTPUT_ZIP" | tee "$OUTPUT_ZIP.sha256"

echo "=================================================================="
echo "SUCCESS! Flashable ZIP created:"
echo "$OUTPUT_ZIP"
echo "=================================================================="
