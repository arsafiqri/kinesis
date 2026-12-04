#!/usr/bin/env bash
set -euo pipefail
base=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
[[ $# == 0 ]] || { echo 'Use Bootstrap.sh --archive ACTUAL_PATH for an authorized local recovery package.' >&2; exit 2; }
exec bash "$base/Bootstrap.sh"
