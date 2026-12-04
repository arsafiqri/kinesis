# Kinesis

Native audiovisual production for AI agents.

Kinesis combines creative direction, design intelligence, and programmable CPU rendering. Create motion graphics, animation, kinetic typography, and audiovisual compositions using Rust or TypeScript.

## Use

Import the complete plugin into a compatible agent. Describe the audiovisual work you want to create. Kinesis initializes its bundled runtime on demand in an authorized, compatible Linux execution environment.

For direct shell use from the plugin directory:

```sh
bash skills/kinesis-rust/Bootstrap.sh
source skills/kinesis-rust/Env.sh
```

See the [authoring API](skills/kinesis-rust/API.md) for Rust and TypeScript workflows. Use trusted projects and authorized media.

## Requirements

- Linux x86-64, glibc 2.35+, Bash, GNU utilities, flock, and writable storage.
- TypeScript authoring: Node.js 22+ and npm.
- Rust authoring: a compatible Rust compiler, Cargo, and linker.

No GPU, external rendering engine, Kinesis account, or API key is required by the bundled runtime. An AI host may have its own account and execution requirements. The plugin requires shell access to its packaged files for rendering.

## Data and permissions

The bundled runtime works offline with local project files. Kinesis does not include its own remote service or telemetry integration. Your agent platform's data handling and permissions still apply.

## License

[Public Use License](LICENSE). Free to use, including for commercial audiovisual work. Original Kinesis materials may not be reused, modified, or redistributed outside the permissions of the license. Separately licensed components retain their terms; see [component licenses](THIRD-PARTY-NOTICES.md).
