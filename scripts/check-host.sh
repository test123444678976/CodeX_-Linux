#!/usr/bin/env bash
# Confirm the LFS host requirements on a Debian/Ubuntu build runner.
set -Eeuo pipefail
required=(bash awk bison bzip2 diff find gawk gcc grep gzip m4 make patch perl python3 sed tar texi2any xz)
missing=()
for cmd in "${required[@]}"; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    missing+=("$cmd")
  fi
done
if (("${#missing[@]}" > 0)); then
  printf 'Missing host tools: %s\n' "${missing[*]}" >&2
  exit 1
fi
gcc --version | head -n1
make --version | head -n1
echo "Host prerequisite check passed."
