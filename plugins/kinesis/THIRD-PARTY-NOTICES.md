# Component licenses

The Kinesis Public Use License applies to original materials within its stated scope. Bundled components bearing separate licenses are not relicensed by it.

The native distribution includes the Rust SDK under its accompanying MIT license and the TypeScript SDK under its accompanying MIT license. Their copyright and license notices are preserved. Third-party dependencies retain their respective licenses.

The bundled native runtime archive is located at `skills/kinesis-rust/runtime/`. After unpacking it, the following files are available under its top-level directory:

- `share/kinesis/sdk/LICENSE` — Rust SDK license.
- `share/kinesis/sdk/THIRD-PARTY.json` — dependency license information.
- `share/kinesis/sdk/vendor/` — bundled dependency source and license notices, including the MPL-2.0 Symphonia components. Recipients can obtain their bundled source here under the applicable licenses.
- `share/kinesis/typescript/kinesis-rust-sdk-0.3.0.tgz` — TypeScript SDK, including its license and authoring example.

MPL-2.0 terms are available at https://www.mozilla.org/MPL/2.0/. No restriction in the Kinesis Public Use License limits rights granted under the separate component licenses.
