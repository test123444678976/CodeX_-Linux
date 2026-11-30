#!/usr/bin/env bash
# Check host prerequisites from the LFS 12.3-systemd host requirements page.
set -Eeuo pipefail
missing=()
check() {
  local cmd="$1"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    missing+=("$cmd")
    return
  fi
  printf '%-12s %s\n' "$cmd" "$(command -v "$cmd")"
}
for cmd in bash awk bison bzip2 coreutils diff find gawk gcc grep gzip m4 make patch perl python3 sed tar texi2any xz; do
  check "$cmd"
done
if (("${#missing[@]}" > 0)); then
  printf 'Missing required host tools: %s\n' "${missing[*]}" >&2
  exit 1
fi
gcc --version | head -n1
make --version | head -n1
