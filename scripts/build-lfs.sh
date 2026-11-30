#!/usr/bin/env bash
# Stage 1: fetch and verify the official source archives for LFS 12.3-systemd.
# This deliberately does not claim to build an OS image yet.
set -Eeuo pipefail

readonly LFS_VERSION="12.3-systemd"
readonly SOURCE_BASE="https://www.linuxfromscratch.org/lfs/downloads/${LFS_VERSION}"
readonly OUTPUT_DIR="${GITHUB_WORKSPACE:-$(pwd)}/build/lfs-sources"

mkdir -p "$OUTPUT_DIR"
cd "$OUTPUT_DIR"

curl --fail --location --silent --show-error "$SOURCE_BASE/wget-list-systemd" -o wget-list
curl --fail --location --silent --show-error "$SOURCE_BASE/md5sums" -o md5sums
wget --input-file=wget-list --continue
md5sum --check md5sums

echo "All listed LFS 12.3-systemd source archives passed MD5 verification."
