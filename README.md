<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="plugins/kinesis/assets/logo-dark.png">
    <img src="plugins/kinesis/assets/logo.png" width="112" alt="Kinesis">
  </picture>
</p>
<h1 align="center">Kinesis</h1>
<p align="center">Bring ideas into motion.</p>
<p align="center">
  <a href="https://github.com/arsafiqri/kinesis/releases/latest"><img src="assets/readme/get-kinesis.svg" alt="Get Kinesis"></a>
  <a href="#installation"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/install-dark.svg"><img src="assets/readme/install.svg" alt="Installation"></picture></a>
</p>

Create motion graphics, kinetic typography, animation, and audiovisual compositions with AI agents. Kinesis combines creative direction, design intelligence, and native Rust rendering.

<p align="center">CPU-only · Offline runtime · Free to use</p>

## Installation

**ChatGPT / compatible agents**

Download the [plugin ZIP](https://github.com/arsafiqri/kinesis/releases/latest/download/kinesis-1.0.0.zip) and import it where custom plugin installation is supported. A compatible shell environment is required for rendering.

**Claude Code**

```text
/plugin marketplace add arsafiqri/kinesis
/plugin install kinesis@kinesis
```

**Codex**

```sh
codex plugin marketplace add arsafiqri/kinesis
```

Select Kinesis in the plugin marketplace.

## Get started

> Create a cinematic motion graphic with geometric shapes and synchronized audio.

Kinesis initializes its native runtime when a compatible, authorized shell is available.

## Requirements

Linux x86-64 with glibc 2.35 or later, Bash, GNU utilities, flock, and writable storage. Node.js 22+ and npm for TypeScript authoring, or a compatible Rust compiler, Cargo, and linker for Rust authoring. No GPU required. Host execution permissions apply.

[Authoring API](plugins/kinesis/skills/kinesis-rust/API.md) · [Plugin documentation](plugins/kinesis/README.md)

## License

[Public Use License](LICENSE). Free for personal and commercial use. Reuse, modification, and redistribution of original Kinesis materials require permission except as provided by the license. [Separately licensed components](plugins/kinesis/THIRD-PARTY-NOTICES.md) retain their own terms.
