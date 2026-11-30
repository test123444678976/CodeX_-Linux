#!/usr/bin/env bash
# Fetch official LFS 12.3-systemd sources into the prepared workspace.
# Full downloads are optional because they require several GB.
set -Eeuo pipefail

readonly VERSION="12.3-systemd"
readonly BASE="https://www.linuxfromscratch.org/lfs/downloads/$VERSION"
readonly WORKSPACE="${GITHUB_WORKSPACE:-$(pwd)}"
readonly LFS_ROOT="${LFS_ROOT:-$WORKSPACE/build/lfs}"
readonly SOURCE_DIR="$LFS_ROOT/sources"
readonly MANIFEST_DIR="$WORKSPACE/build/lfs-sources"

mkdir -p "$SOURCE_DIR" "$MANIFEST_DIR"
curl --fail --location --silent --show-error "$BASE/wget-list-systemd" -o "$MANIFEST_DIR/wget-list"
curl --fail --location --silent --show-error "$BASE/md5sums" -o "$MANIFEST_DIR/md5sums"

if [[ "${DOWNLOAD_ARCHIVES:-0}" == "1" ]]; then
  cd "$SOURCE_DIR"
  wget --input-file="$MANIFEST_DIR/wget-list" --continue
  cp "$MANIFEST_DIR/md5sums" ./md5sums
  md5sum --check md5sums
  rm md5sums
  echo "Downloaded and verified all LFS source archives."
else
  echo "Downloaded source manifests only. Set DOWNLOAD_ARCHIVES=1 to fetch all archives."
fi
