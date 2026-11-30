#!/usr/bin/env bash
# Fetch official LFS 12.3-systemd source manifests and optionally archives.
set -Eeuo pipefail
readonly VERSION="12.3-systemd"
readonly BASE="https://www.linuxfromscratch.org/lfs/downloads/$VERSION"
readonly WORKSPACE="${GITHUB_WORKSPACE:-$(pwd)}"
readonly LFS_ROOT="${LFS_ROOT:-$WORKSPACE/build/lfs}"
readonly SOURCE_DIR="$LFS_ROOT/sources"
readonly MANIFEST_DIR="$WORKSPACE/build/lfs-sources"
readonly MODE="${SOURCE_SET:-manifests}"

mkdir -p "$SOURCE_DIR" "$MANIFEST_DIR"
curl --fail --location --silent --show-error "$BASE/wget-list-systemd" -o "$MANIFEST_DIR/wget-list"
curl --fail --location --silent --show-error "$BASE/md5sums" -o "$MANIFEST_DIR/md5sums"

case "$MODE" in
  manifests)
    echo "Fetched official manifests only."
    ;;
  toolchain)
    # Chapter 5: Binutils pass 1, GCC pass 1, Linux API headers, Glibc,
    # Libstdc++ pass 1. Dependencies are included for the GCC build.
    names=(
      binutils-2.44.tar.xz
      gcc-14.2.0.tar.xz
      linux-6.13.4.tar.xz
      glibc-2.41.tar.xz
      mpfr-4.2.1.tar.xz
      gmp-6.3.0.tar.xz
      mpc-1.3.1.tar.gz
    )
    for name in "${names[@]}"; do
      url="$(awk -v n="$name" 'index($0,n) {print; exit}' "$MANIFEST_DIR/wget-list")"
      [[ -n "$url" ]] || { echo "URL missing from official manifest: $name" >&2; exit 1; }
      wget --continue --directory-prefix="$SOURCE_DIR" "$url"
    done
    ;;
  all)
    cd "$SOURCE_DIR"
    wget --input-file="$MANIFEST_DIR/wget-list" --continue
    cp "$MANIFEST_DIR/md5sums" ./md5sums
    md5sum --check md5sums
    rm md5sums
    ;;
  *)
    echo "SOURCE_SET must be manifests, toolchain, or all." >&2
    exit 2
    ;;
esac
