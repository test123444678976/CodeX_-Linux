#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="${LFS_ROOT:-$PWD/build/lfs}"
MANIFESTS="${GITHUB_WORKSPACE:-$PWD}/build/lfs-sources"
REPORT="${GITHUB_WORKSPACE:-$PWD}/build/lfs-preparation.txt"
fail() { echo "LFS validation failed: $*" >&2; exit 1; }
[[ -f "$ROOT/.lfs-root" ]] || fail "workspace marker missing"
[[ -d "$ROOT/tools" && -d "$ROOT/sources" ]] || fail "tools/sources directories missing"
[[ -L "$ROOT/bin" && "$(readlink "$ROOT/bin")" == "usr/bin" ]] || fail "/bin link invalid"
[[ -L "$ROOT/lib" && "$(readlink "$ROOT/lib")" == "usr/lib" ]] || fail "/lib link invalid"
[[ -f "$MANIFESTS/wget-list" && -s "$MANIFESTS/wget-list" ]] || fail "source list missing"
[[ -f "$MANIFESTS/md5sums" && -s "$MANIFESTS/md5sums" ]] || fail "checksum list missing"
count="$(grep -cE '^https?://' "$MANIFESTS/wget-list" || true)"
(( count > 0 )) || fail "source list has no URLs"
mkdir -p "$(dirname "$REPORT")"
{
  echo "LFS book: 12.3-systemd"
  echo "Architecture target: x86_64-lfs-linux-gnu"
  echo "Source URLs: $count"
  echo "Workspace: $ROOT"
  echo "Compiled packages: 0"
  echo "Bootable image: no"
  df -h "$ROOT" | tail -n1 | awk '{print "Workspace disk: " $4 " available"}'
} > "$REPORT"
cat "$REPORT"
