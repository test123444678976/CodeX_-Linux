#!/usr/bin/env bash
# Fetch official LFS source manifests. Archives are opt-in because they need
# several gigabytes of workspace storage.
set -Eeuo pipefail
readonly VERSION="12.3-systemd"
readonly BASE="https://www.linuxfromscratch.org/lfs/downloads/$VERSION"
readonly OUT="${GITHUB_WORKSPACE:-$(pwd)}/build/lfs-sources"
mkdir -p "$OUT"
cd "$OUT"
curl --fail --location --silent --show-error "$BASE/wget-list-systemd" -o wget-list
curl --fail --location --silent --show-error "$BASE/md5sums" -o md5sums
if [[ "${DOWNLOAD_ARCHIVES:-0}" == "1" ]]; then
  wget --input-file=wget-list --continue
  md5sum --check md5sums
else
  echo "Downloaded source manifests only. Set DOWNLOAD_ARCHIVES=1 to fetch all archives."
fi
