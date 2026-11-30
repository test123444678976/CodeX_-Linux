#!/usr/bin/env bash
# Prepare a disposable LFS build tree without modifying partitions or disks.
set -Eeuo pipefail
readonly LFS_ROOT="${LFS_ROOT:-$PWD/build/lfs}"
readonly TOOLS_DIR="$LFS_ROOT/tools"
readonly SOURCES_DIR="$LFS_ROOT/sources"

if [[ "$LFS_ROOT" != "$PWD/"* ]]; then
  echo "LFS_ROOT must be inside the workspace for this CI preparation step." >&2
  exit 1
fi
mkdir -p "$TOOLS_DIR" "$SOURCES_DIR"
chmod a+wt "$SOURCES_DIR"
mkdir -p "$LFS_ROOT"/{etc,var}
ln -snf usr/bin "$LFS_ROOT/bin"
ln -snf usr/lib "$LFS_ROOT/lib"
ln -snf usr/lib "$LFS_ROOT/lib64"
ln -snf usr/sbin "$LFS_ROOT/sbin"
mkdir -p "$LFS_ROOT/usr"/{bin,lib,sbin}
printf '%s\n' "$LFS_ROOT" > "$LFS_ROOT/.lfs-root"
printf 'Prepared LFS workspace at %s\n' "$LFS_ROOT"
du -sh "$LFS_ROOT"
