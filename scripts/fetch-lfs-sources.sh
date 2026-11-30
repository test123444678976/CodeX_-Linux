#!/usr/bin/env bash
set -Eeuo pipefail
VERSION=12.3-systemd
BASE="https://www.linuxfromscratch.org/lfs/downloads/$VERSION"
OUT="${GITHUB_WORKSPACE:-$(pwd)}/build/lfs-sources"
mkdir -p "$OUT"
cd "$OUT"
curl -fsSL "$BASE/wget-list-systemd" -o wget-list
curl -fsSL "$BASE/md5sums" -o md5sums
wget --input-file=wget-list --continue
md5sum --check md5sums
