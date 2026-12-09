<p><a href="https://github.com/kova-pl/kova"><img src="https://raw.githubusercontent.com/kova-pl/kova/main/assets/brand/kova-logo.svg" alt="Kova" width="44" /></a></p>

# kova-pl/examples

> **Experimental:** Kova and its ecosystem packages are under active early development. APIs, syntax, tooling, and binary formats may change without notice and are not yet recommended for production use.

`kova-pl/examples` collects self-contained Kova workspace examples covering modal memory and wire parsing (`01-modal-islands-and-wire`), transactional HTTP and SQLite services (`02-admin-service`), capability-bounded network proxies (`03-ai-gateway`), hermetic CLI packaging (`04-safe-pack-cli`), agent-oriented console UI (`05-ops-console-ui`), and standalone browser Web Worker / UI playground (`06-browser-playground`). Each member illustrates package layout, capability boundaries, and deterministic testing without relying on external tutorials.

## License

Unless explicitly stated otherwise, original code in this repository is dual-licensed under either of:

- [Apache License, Version 2.0](./LICENSE-APACHE)
- [MIT License](./LICENSE-MIT)

at your option (`Apache-2.0 OR MIT`). See [LICENSE](./LICENSE) for details.

### Brand & Artwork Copyright

The **Kova** name and logo are separately copyrighted (`All rights reserved`) and are **not** licensed under Apache-2.0 or MIT. See [TRADEMARK.md](https://github.com/kova-pl/kova/blob/main/TRADEMARK.md).

## `06-browser-playground`

Standalone Kova Web Worker / UI Playground with modal diagnostics, deterministic preview protocol, and Node ESM test suite (`bash 06-browser-playground/run_tests.sh`).
