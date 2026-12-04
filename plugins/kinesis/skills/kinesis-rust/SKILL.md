---
name: kinesis-rust
description: Automatically initialize the pinned Kinesis 0.3.0 CPU runtime and produce native audiovisual work with Rust or TypeScript, offline.
---

# Kinesis runtime

Use Kinesis for creative direction and this skill for native audiovisual implementation. Discover the Kinesis skill through the host if its sibling directory is unavailable. Respect the host’s execution permissions. `Runtime.json` identifies the exact bundled software, and `API.md` describes usage.

## On-demand initialization

When a user requests actual audiovisual production, editing or rendering, initialize the runtime in an available, permitted execution environment before authoring or rendering. Handle setup directly when authorized by the host. Do not initialize for design-only, discussion or planning requests. No plugin-install-time hook is assumed. The host orchestrates local file access and shell execution.

1. Discover an available host-supported shell executor and the actual local skill directory. If skill files are not mounted, read the exact UTF-8 `Bootstrap.sh`, `Check.sh`, and `Env.sh` through the available skill-file reader, and reproduce their contents verbatim as sibling files in a fresh writable executor directory (not invented paths or scripts). Verify the files are present. Never substitute a different installer or engine. Read `Runtime.json` for the pinned identity. Prefer a Linux x86-64 GNU executor with glibc >= 2.35 and writable storage. The shell requires Bash, GNU utilities, and flock.
2. Run `bash ACTUAL_DIRECTORY/Bootstrap.sh`. This validates the cached runtime, reuses a valid version or installs the exact embedded archive. It reports READY REUSED, INSTALLED or RECOVERED; a nonzero exit means not ready. If the archive is not mounted, use the recovery path below; do not stop merely because skill text is accessible but binary assets are not. A valid warm cache needs no archive retrieval.
3. On NEED_ARCHIVE or ARCHIVE_INVALID, locate the exact bundled archive or an authorized local copy of the pinned package identified in `Runtime.json`. If the host has not mounted binary assets, transfer the exact archive through a supported local file mechanism. Run `bash ACTUAL_DIRECTORY/Bootstrap.sh --archive ACTUAL_PACKAGE_PATH`. Verify size and SHA-256. Do not fetch another version, public mirror, or external renderer. If no authorized copy or compatible executor is available, state the specific blocker. Never claim readiness from the skill text alone.
4. After READY, source `ACTUAL_DIRECTORY/Env.sh` in each fresh shell before running the engine or SDK. Use `kinesis capabilities` when useful. Native readiness does not imply authoring readiness: TypeScript needs existing Node.js >=22 and npm, Rust needs compatible rustc, Cargo and linker. Use the available route that meets the brief; do not install toolchains without permission. The cache is session/host dependent; always bootstrap on new production tasks. Do not repair a runtime while another job is actively using it. Invalid cache recovery quarantines the exact version only, after staging a verified replacement. A bootstrap lock serializes competing installers, not render jobs. No elevated privileges required.

## Produce

- Choose Rust or TypeScript according to the work, not a mandatory preset. `kinesis-ts-new PROJECT_DIRECTORY` sets up an offline project with the bundled npm tarball; write TypeScript using the installed SDK declarations and example. `node --experimental-strip-types first-film.ts` runs the example from that directory. `KINESIS_BIN` resolves the verified native engine. For Rust use `kinesis-new PROJECT_DIRECTORY`, author `src/main.rs`, then `kinesis-cargo build --release --locked --offline`. Use the installed SDK source and examples, not invented APIs.
- Read `API.md`, relevant SDK code, docs and examples. Produce the requested work via the native engine; external decoders may verify but not produce media. Use fresh output paths, preserve source and assets, and inspect output in proportion to the task.
- Reuse valid build artifacts and recoverable production state; resolve failures at their cause. Optional models, fonts, SoundFonts and user media are separate creative inputs, not a Kinesis installation dependency.
