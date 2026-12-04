#!/usr/bin/env bash
set -euo pipefail
base=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
source "$base/Env.sh"
"$KINESIS_BIN" --version
printf 'Native runtime ready: %s\n' "$KINESIS_HOME"
if command -v node >/dev/null && command -v npm >/dev/null && node -e 'process.exit(Number(process.versions.node.split(".")[0]) < 22 ? 1 : 0)'; then printf 'TypeScript host: ready (%s)\n' "$(node --version)"; else echo 'TypeScript host: Node.js 22+ / npm unavailable'; fi
if command -v cargo >/dev/null && command -v rustc >/dev/null; then printf 'Rust toolchain detected: %s\n' "$(rustc --version)"; else echo 'Rust authoring: compiler/toolchain unavailable'; fi
