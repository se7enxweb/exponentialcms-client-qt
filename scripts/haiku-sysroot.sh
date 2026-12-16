#!/usr/bin/env bash
# Puts HaikuPorts packages into the sysroot of Haiku's cross-compiler image (ghcr.io/haiku/cross-compiler, whose
# boot/system is /system): scripts/haiku-sysroot.sh [--arch x86_64] <package>... Takes the newest build of each
# package from the HaikuPorts repository and extracts it with the image's `package` tool. Used by CI only.
set -euo pipefail
arch=x86_64
if [ "${1:-}" = "--arch" ]; then arch=$2; shift 2; fi
repo="https://eu.hpkg.haiku-os.org/haikuports/master/$arch/current"
root=${HAIKU_SYSTEM:-/system}
work=$(mktemp -d)
curl -fsSL "$repo/package.list" -o "$work/package.list"
for name in "$@"; do
  file=$(grep -E "^${name}-[0-9][^-]*-[0-9]+-(${arch}|any)\.hpkg$" "$work/package.list" | sort -V | tail -1)
  if [ -z "$file" ]; then echo "FAIL $name is not in $repo"; exit 1; fi
  curl -fsSL "$repo/packages/$file" -o "$work/$file"
  package extract -C "$root" "$work/$file"
  echo "PASS $file"
done
rm -rf "$work"
