#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# Automatizovaný build skript pro Xiaomi Redmi 7 (onclite) - LineageOS 24
# BakaSU + SUSFS v2.3.0 (Proton Clang 13)
# ==============================================================================

WORK_DIR="$HOME/kernel_build"
PATCH_DIR="$WORK_DIR/github_release"
KERNEL_DIR="$WORK_DIR/kernel"
BAKASU_DIR="$WORK_DIR/bakasu"
CLANG_DIR="$WORK_DIR/proton-clang"
AK3_DIR="$WORK_DIR/anykernel"
OUT_DIR="$KERNEL_DIR/out"

DATE_TAG=$(date +"%Y%m%d")
OUTPUT_ZIP="$WORK_DIR/LOS24-onclite-BakaSU-SUSFS-v2.3.0-Proton-$DATE_TAG.zip"

echo "=== 1. Kontrola a příprava nástrojů ==="
if [ ! -d "$CLANG_DIR" ]; then
    echo "Stahuji Proton Clang..."
    git clone --depth=1 https://github.com "$CLANG_DIR"
fi
[ -f "$CLANG_DIR/bin/ld" ] && mv "$CLANG_DIR/bin/ld" "$CLANG_DIR/bin/ld.bak"

if [ ! -d "$AK3_DIR" ]; then
    echo "Stahuji AnyKernel3..."
    git clone --depth=1 https://github.com "$AK3_DIR"
fi

echo "=== 2. Aktualizace zdrojového kódu BakaSU ==="
if [ -d "$BAKASU_DIR" ]; then
    git -C "$BAKASU_DIR" reset --hard HEAD
    git -C "$BAKASU_DIR" pull --rebase
else
    git clone https://github.com "$BAKASU_DIR"
fi

if [ -f "$PATCH_DIR/0002-bakasu-selinux-hide-cast.patch" ]; then
    echo "Aplikuji patch pro BakaSU..."
    git -C "$BAKASU_DIR" apply "$PATCH_DIR/0002-bakasu-selinux-hide-cast.patch"
fi

echo "=== 3. Aktualizace a patchování zdrojového kódu jádra ==="
if [ -d "$KERNEL_DIR" ]; then
    git -C "$KERNEL_DIR" reset --hard HEAD
    git -C "$KERNEL_DIR" clean -fdx -e out
    git -C "$KERNEL_DIR" pull --rebase
else
    git clone --depth=1 -b lineage-24.0 https://codeberg.org "$KERNEL_DIR"
fi

cd "$KERNEL_DIR"
ln -sf "$BAKASU_DIR/kernel" drivers/kernelsu

if [ -f "$PATCH_DIR/0001-onclite-susfs-v2.3.0-and-bakasu-compat.patch" ]; then
    echo "Aplikuji kompletní SUSFS v2.3.0 + BakaSU patch..."
    git apply "$PATCH_DIR/0001-onclite-susfs-v2.3.0-and-bakasu-compat.patch"
else
    echo "CHYBA: Nenalezen patch $PATCH_DIR/0001-onclite-susfs-v2.3.0-and-bakasu-compat.patch"
    exit 1
fi

echo "=== 4. Příprava konfigurace (.config) ==="
rm -rf "$OUT_DIR" && mkdir -p "$OUT_DIR"
cp "$PATCH_DIR/onclite_bakasu_susfs.config" "$OUT_DIR/.config"

export PATH="$CLANG_DIR/bin:/usr/bin:$PATH"
make O="$OUT_DIR" ARCH=arm64 olddefconfig

echo "=== 5. Spuštění kompilace jádra ==="
make -j"$(nproc)" O="$OUT_DIR" \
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

echo "=== 6. Spojení Image.gz + DTB a vytvoření AnyKernel3 ZIPu ==="
if [ ! -f "$PATCH_DIR/orig_dtb_blob.bin" ]; then
    echo "CHYBA: Nenalezen soubor $PATCH_DIR/orig_dtb_blob.bin"
    exit 1
fi

rm -f "$AK3_DIR/Image.gz" "$AK3_DIR/Image.gz-dtb"
cat "$OUT_DIR/arch/arm64/boot/Image.gz" "$PATCH_DIR/orig_dtb_blob.bin" > "$AK3_DIR/Image.gz-dtb"

cd "$AK3_DIR"
zip -r9 "$OUTPUT_ZIP" * -x .git README.md '*placeholder'

echo "=================================================================="
echo "HOTOVO! Flashovací balíček byl úspěšně vytvořen:"
echo "$OUTPUT_ZIP"
echo "=================================================================="
