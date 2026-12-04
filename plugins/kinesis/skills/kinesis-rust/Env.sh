#!/usr/bin/env bash
# Source from the actual plugin skill directory; no downloads or installation here.
_kinesis_env() {
    local root="${KINESIS_CACHE_ROOT:-${XDG_CACHE_HOME:-$HOME/.cache}/kinesis}/plugin-runtime"
    KINESIS_HOME="$root/kinesis-runtime-0.3.0-linux-x86_64-gnu"
    KINESIS_BIN="$KINESIS_HOME/bin/kinesis"
    KINESIS_SDK="$KINESIS_HOME/share/kinesis/sdk"
    KINESIS_TS="$KINESIS_HOME/share/kinesis/typescript/kinesis-rust-sdk-0.3.0.tgz"
    [[ -x "$KINESIS_BIN" && -f "$KINESIS_SDK/Cargo.lock" && -d "$KINESIS_SDK/vendor" && -f "$KINESIS_TS" ]] || { echo 'Bundled Kinesis runtime not initialized.' >&2; return 1; }
    [[ $(cat "$KINESIS_HOME/.kinesis-bundle-sha256" 2>/dev/null) == a800c07ae4626e987d5cc553460b3c94c8c5faf39b5687c32174302cab6f3602 ]] || return 1
    printf '%s  %s\n' a82213ba1bfc830d948076c46864d20295cc019d01bf464718a2910aae16b357 "$KINESIS_BIN" | sha256sum -c --status - || return 1
    printf '%s  %s\n' f767cf6c372e6e04cb56098a8b4be84e98d3389accf6fb53326304fa1c305331 "$KINESIS_TS" | sha256sum -c --status - || return 1
    [[ $("$KINESIS_BIN" --version) == 'kinesis 0.3.0' ]] || return 1
    export KINESIS_HOME KINESIS_BIN KINESIS_SDK KINESIS_TS CARGO_NET_OFFLINE=true
    export PATH="$KINESIS_HOME/bin:$PATH"
}
_kinesis_env || { unset -f _kinesis_env; return 1 2>/dev/null || exit 1; }
unset -f _kinesis_env
kinesis-cargo() { command cargo --config "$KINESIS_SDK/.cargo/config.toml" "$@"; }
kinesis-new() (
    set -euo pipefail
    [[ $# == 1 && $1 != -* ]] || { echo 'usage: kinesis-new PROJECT_DIRECTORY' >&2; exit 2; }
    command -v cargo >/dev/null && command -v rustc >/dev/null || { echo 'Rust toolchain unavailable.' >&2; exit 1; }
    [[ "$KINESIS_SDK" != *'"'* && "$KINESIS_SDK" != *\\* && "$KINESIS_SDK" != *$'\n'* ]] || exit 2
    mkdir -- "$1"; cd -- "$1"; mkdir src
    cp "$KINESIS_SDK/examples/quickstart.rs" src/main.rs
    cp "$KINESIS_SDK/Cargo.lock" Cargo.lock
    printf '[package]\nname = "kinesis-work"\nversion = "0.1.0"\nedition = "2021"\n\n[dependencies]\nkinesis = { path = "%s", features = ["delivery"] }\n' "$KINESIS_SDK" > Cargo.toml
    kinesis-cargo generate-lockfile --offline
)
kinesis-ts-new() (
    set -euo pipefail
    [[ $# == 1 && $1 != -* ]] || { echo 'usage: kinesis-ts-new PROJECT_DIRECTORY' >&2; exit 2; }
    command -v node >/dev/null && command -v npm >/dev/null && node -e 'process.exit(Number(process.versions.node.split(".")[0]) < 22 ? 1 : 0)' || { echo 'Node.js 22+ and npm required.' >&2; exit 1; }
    mkdir -- "$1"; cd -- "$1"
    printf '{"name":"kinesis-work","version":"0.1.0","private":true,"type":"module"}\n' > package.json
    npm install --offline --no-audit --no-fund --ignore-scripts --save-exact "$KINESIS_TS"
    cp node_modules/@kinesis-rust/sdk/examples/first-film.ts .
)
