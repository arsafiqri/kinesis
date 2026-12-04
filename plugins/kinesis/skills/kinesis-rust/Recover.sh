#!/usr/bin/env bash
# Same idempotent transaction; never force a reinstall of a valid cache.
set -euo pipefail
base=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
exec bash "$base/Bootstrap.sh" "$@"
