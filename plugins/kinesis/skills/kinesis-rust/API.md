# Kinesis 0.3.0 — production API

Before production, follow `SKILL.md`: run `Bootstrap.sh` from its actual local directory, supplying `--archive ACTUAL_PATH` only when recovering the identical pinned package from an authorized local copy. Wait for READY and a successful exit. Source its `Env.sh` in each fresh shell. `KINESIS_BIN` is the verified native executable, `KINESIS_SDK` the bundled Rust SDK, and `KINESIS_TS` the offline npm tarball. Use `kinesis capabilities` to discover actual features. `Bootstrap.sh --check-only` verifies a cache without installing or recovering; `Install.sh` and `Recover.sh` are idempotent bootstrap entrypoints.

## TypeScript

`kinesis-ts-new PROJECT_DIRECTORY`; enter the directory and inspect `first-film.ts` and `node_modules/@kinesis-rust/sdk/dist/index.d.ts`. `new Kinesis()` uses the verified binary through `KINESIS_BIN`. `render(work, { workspace, signal })` supplies programmable sRGBA8 frame and stereo Float32 PCM callbacks. Use absolute frame/sample indices and rational fps; outputs must be fresh MP4 paths within the workspace. `plan`, `run`, `capabilities`, `recover` expose the native graph and recovery. Run `node --experimental-strip-types first-film.ts`. TypeScript uses a single native child process; no npm runtime dependencies or registry fetch.

## Rust

`kinesis-new PROJECT_DIRECTORY`; enter it, read `$KINESIS_SDK/docs/PRODUCTION-RUST.md`, `examples/`, `src/` and `crates/`, author `src/main.rs`, build `kinesis-cargo build --release --locked --offline`. Use a compatible host Rust toolchain and linker. Enable `av1`, `speech`, `voice` only as required. The Rust SDK exposes native visual, audio, composition, media, and computation primitives. Use actual signatures.

Both routes share the native engine. Available MP4 profiles: H.264/AAC, H.264 I_PCM/ALAC, AV1/ALAC. Choose based on quality and playback requirements. Review actual output. Optional assets are provided separately. No external production engine.
