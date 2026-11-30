#!/usr/bin/env bash
# Initial LFS source preparation. This does not yet build a bootable system.
set -Eeuo pipefail
LFS=/mnt/lfs
LFS_VERSION=12.3
LFS_SRC="https://www.linuxfromscratch.org/lfs/downloads/${LFS_VERSION}"
if [[ "$(id -u)" -ne 0 ]]; then echo "Run as root." >&2; exit 1; fi
if [[ -e "$LFS" ]]; then echo "$LFS exists; refusing to overwrite." >&2; exit 1; fi
mkdir -p "$LFS/sources"
chmod a+wt "$LFS/sources"
curl -fsSL "$LFS_SRC/wget-list-sysv" -o "$LFS/wget-list"
curl -fsSL "$LFS_SRC/md5sums" -o "$LFS/md5sums"
cd "$LFS/sources"
wget --input-file="$LFS/wget-list" --continue
md5sum -c "$LFS/md5sums"
echo "Verified LFS sources. Full package build and ISO assembly are not implemented yet." >&2
exit 2
