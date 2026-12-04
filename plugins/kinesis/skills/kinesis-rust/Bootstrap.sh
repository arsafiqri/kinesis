#!/usr/bin/env bash
# On-demand, offline, pinned runtime initialization. No network access.
set -euo pipefail
export LC_ALL=C
umask 077
base=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
name=kinesis-runtime-0.3.0-linux-x86_64-gnu
archive_hash=a800c07ae4626e987d5cc553460b3c94c8c5faf39b5687c32174302cab6f3602
tree_hash=0d2a4f06f2cb9ff1fef498bda0e3b76c6a89d9cef6e99d0d2146dafb02ccbb72
archive="$base/runtime/$name.tar.gz"
usage() { echo 'usage: Bootstrap.sh [--archive VERIFIED_LOCAL_ARCHIVE] [--check-only]' >&2; exit 2; }
fail() { local code=$1; shift; printf 'KINESIS_BOOTSTRAP %s %s\n' "$code" "$*" >&2; exit 1; }
check_only=0
while (($#)); do case "$1" in
  --archive) [[ $# -ge 2 && -n "$2" ]] || usage; archive=$2; shift 2;;
  --check-only) check_only=1; shift;;
  *) usage;;
esac; done
for cmd in uname getconf sort sha256sum find xargs tar flock mktemp stat mv rm mkdir chmod cp cat head; do command -v "$cmd" >/dev/null || fail HOST_UNSUPPORTED "Missing command: $cmd"; done
[[ $(uname -s) == Linux && $(uname -m) == x86_64 ]] || fail HOST_UNSUPPORTED 'Linux x86-64 required'
libc=$(getconf GNU_LIBC_VERSION 2>/dev/null) || fail HOST_UNSUPPORTED 'GNU libc required'
[[ $libc == 'glibc '* ]] || fail HOST_UNSUPPORTED 'GNU libc required'
[[ $(printf '%s\n' 2.35 "${libc#glibc }" | sort -V | head -n1) == 2.35 ]] || fail HOST_UNSUPPORTED 'glibc >= 2.35 required'
root="${KINESIS_CACHE_ROOT:-${XDG_CACHE_HOME:-$HOME/.cache}/kinesis}/plugin-runtime"
mkdir -p -- "$root" || fail CACHE_UNAVAILABLE 'Cache not writable'
[[ -d "$root" && ! -L "$root" && -O "$root" && -w "$root" ]] || fail CACHE_UNAVAILABLE 'Cache must be owned, writable and not a symlink'
chmod 700 -- "$root"
[[ ! -L "$root/.bootstrap.lock" ]] || fail CACHE_UNAVAILABLE 'Unsafe lock path'
exec 9>"$root/.bootstrap.lock"
flock -w 90 9 || fail CACHE_BUSY 'Bootstrap lock unavailable'
target="$root/$name"
# Reject unexpected object types and hash all regular files including filenames.
# Ignore only the installer marker; verify it separately. Never execute before checks.
valid_tree() (
  set -euo pipefail
  local d=$1 actual
  [[ -d "$d" && ! -L "$d" && -O "$d" ]] || return 1
  cd -- "$d" || return 1
  [[ -f .kinesis-bundle-sha256 && ! -L .kinesis-bundle-sha256 && $(cat .kinesis-bundle-sha256) == "$archive_hash" ]] || return 1
  [[ -z $(find . ! -type d ! -type f -print -quit) ]] || return 1
  [[ -z $(find . -type f -links +1 -print -quit) ]] || return 1
  actual=$(find . -type f ! -path './.kinesis-bundle-sha256' -print0 | sort -z | xargs -0 -r sha256sum | sha256sum) || return 1
  [[ ${actual%% *} == "$tree_hash" && -x bin/kinesis ]] || return 1
  [[ $(bin/kinesis --version) == 'kinesis 0.3.0' ]] || return 1
)
ready() { printf 'KINESIS_BOOTSTRAP READY %s\n' "$1"; bash "$base/Check.sh"; }
if valid_tree "$target"; then ready REUSED; exit; fi
((check_only == 0)) || fail CACHE_INVALID 'No verified runtime in this cache'
[[ -f "$archive" ]] || fail NEED_ARCHIVE "Locate exact bundled or authorized local package $name.tar.gz, then use --archive ACTUAL_PATH"
[[ $(stat -Lc %s -- "$archive") == 33947720 ]] || fail ARCHIVE_INVALID 'Archive size mismatch'
# Use a private snapshot so verification and extraction consume identical bytes.
staging=$(mktemp -d "$root/.stage.XXXXXXXX")
trap 'rm -rf -- "$staging"' EXIT
cp -- "$archive" "$staging/package.tar.gz"
actual=$(sha256sum "$staging/package.tar.gz")
[[ ${actual%% *} == "$archive_hash" ]] || fail ARCHIVE_INVALID 'Archive SHA-256 mismatch'
tar --no-same-owner -xzf "$staging/package.tar.gz" -C "$staging"
printf '%s\n' "$archive_hash" > "$staging/$name/.kinesis-bundle-sha256"
valid_tree "$staging/$name" || fail STAGED_INVALID 'Extracted runtime failed verification'
mode=INSTALLED
# Only move aside the exact invalid version. Keep it for inspection; do not delete it.
if [[ -e "$target" || -L "$target" ]]; then
  quarantine=$(mktemp -d "$root/.quarantine.XXXXXXXX")
  mv -T -- "$target" "$quarantine/$name" || fail RECOVERY_FAILED 'Could not quarantine invalid runtime'
  mode=RECOVERED
fi
mv -T -- "$staging/$name" "$target"
valid_tree "$target" || fail CACHE_INVALID 'Published runtime failed verification'
ready "$mode"
