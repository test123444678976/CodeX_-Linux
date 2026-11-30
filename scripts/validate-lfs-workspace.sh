#!/usr/bin/env bash
# Validate the prepared LFS workspace and source metadata.
set -Eeuo pipefail
ROOT="${LFS_ROOT:-$PWD/build/lfs}"
SOURCES="${GITHUB_WORKSPACE:-$PWD}/build/lfs-sources"
fail() { echo "LFS validation failed: $*" >&2; exit 1; }
[[ -f "$ROOT/.lfs-root" ]] || fail "workspace marker missing"
[[ -d "$ROOT/tools" && -d "$ROOT/sources" ]] || fail "tools/sources directories missing"
[[ -L "$ROOT/bin" && "$(readlink "$ROOT/bin")" == "usr/bin" ]] || fail "/bin link invalid"
[[ -L "$ROOT/lib" && "$(readlink "$ROOT/lib")" == "usr/lib" ]] || fail "/lib link invalid"
[[ -f "$SOURCES/wget-list" && -s "$SOURCES/wget-list" ]] || fail "LFS source list missing"
[[ -f "$SOURCES/md5sums" && -s "$SOURCES/md5sums" ]] || fail "LFS checksum list missing"
count="$(grep -cE '^https?://' "$SOURCES/wget-list" || true)"
(( count > 0 )) || fail "source list contains no URLs"
printf 'Workspace valid; %s source URLs listed. No packages have been compiled yet.\n' "$count"
