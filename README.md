# kovar-example

Idiomatic, self-contained workspace demonstrating the Kovar programming language (`.kova`) across systems parsing, transactional backend services, high-concurrency data planes, hermetic CLI tooling, and agent-native UI.

All packages align with the Kovar v1.0 world-graded modal `MemManager` kernel (`R1`--`R7`), static single-file `mod.kova` workspace governance, zero-coloring stackful coroutines, and deterministic simulation testing (`test.sim`).

## Workspace Matrix

| Member | Domain | Core Language & Ecosystem Capabilities |
| :--- | :--- | :--- |
| [`01-modal-islands-and-wire`](./01-modal-islands-and-wire) | **Modal Memory & Zero-Alloc Parsing** | `ArenaIsland` -> `O(1) freeze(move m)` -> `FrozenIsland`, `ref mut` / `ref frozen` / `ref` subtype lattice (zero `<'a>`), `scratch.evacuate`, `SlotMap[Tag, T]` + `Handle[Tag]`, `@repr(.bitpack_be)` byte-slice destructuring, `@derive(JsonProject)` zero-DOM streaming projection, `comptime compile_lexer` DFA |
| [`02-admin-service`](./02-admin-service) | **Transactional Backend Service** | `std.http` + `x.sqlite` WAL, typed `Key[AuthPrincipal]` scoped context, `SecretBytes` redaction, Argon2id + Ed25519 + single-use token rotation, `Patch[T]` partial updates, explicit `db.in_tx` combinator, `using` / `errdefer`, `ManualClock` & `SimFs` crash-recovery tests |
| [`03-ai-gateway`](./03-ai-gateway) | **Microkernel AI Data Plane** | Capability-restricted data plane (`[.net, .env]`, zero `.fs`/`.proc`), `x.script.ts` zero-build TypeScript 7.0 policy plugins inside `FrozenIsland` + `std.err.isolate` (`TrapKind.QuotaExceeded`), `@no_suspend` Peak-EWMA routing, `task.race` tail-latency hedging, zero-copy SSE cancel propagation |
| [`04-safe-pack-cli`](./04-safe-pack-cli) | **Hermetic CLI & Safe Archiver** | Hybrid `mod.kova` with programmable `pub fn build(mut b: Build) -> void`, zero-`.net` sandbox (`[.fs, .env]`), side-effect-free `std.dotenv` (`CommandSubstitutionForbidden`), `x.toml`, formula-safe `std.csv`, `with (fs: dir)` confinement, pure-Kovar `std.compress` (`zstd` + `Tar` + `Zip` with `DecompressLimits`) |
| [`05-ops-console-ui`](./05-ops-console-ui) | **Agent-First Isomorphic Console** | `std.ui` `ReactiveGraph` with `SelectorHandle` (`O(1)` keyed row fanout), zero-margin perceptual layout (`Surface` / `Stack` / `DataTable`), `@sensitive` four-state `AgentPolicy`, non-preemptive dual focus (`Human` vs `Agent`), `snapshot` / `query` / `act` symbolic bridge, `History.undo_source(.Agent)`, `UiClock` verification |

## Repository Layout

```text
kovar-example/
├── mod.kova                              # Static workspace manifest & shared dependency pool
├── 01-modal-islands-and-wire/            # Pure compute & wire parsing (capabilities: [])
│   ├── mod.kova
│   ├── src/{main,islands,wire}.kova
│   └── tests/modal_and_wire_test.kova
├── 02-admin-service/                     # HTTP + SQLite RBAC service (capabilities: [.net, .fs, .env])
│   ├── mod.kova
│   ├── src/{main,domain,auth,repo,handlers}.kova
│   └── tests/admin_dst_test.kova
├── 03-ai-gateway/                        # LLM proxy + TS 7.0 plugin sandbox (capabilities: [.net, .env])
│   ├── mod.kova
│   ├── src/{main,protocol,balancer,plugin_ts,proxy}.kova
│   └── tests/gateway_sim_test.kova
├── 04-safe-pack-cli/                     # Config & zstd/tar/zip CLI (capabilities: [.fs, .env] + build fn)
│   ├── mod.kova
│   ├── src/{main,config,packager}.kova
│   └── tests/pack_security_test.kova
└── 05-ops-console-ui/                    # Agent-native UI & symbolic bridge (capabilities: [.net])
    ├── mod.kova
    ├── src/{main,model,view}.kova
    └── tests/console_agent_test.kova
```

## Verification Commands

```bash
# Type-check all workspace members and verify modal island / capability boundaries
kova check --workspace

# Run unit tests, fuzz harnesses, and deterministic simulation suites (zero real sockets)
kova test --workspace

# Inspect package capability graph and .bmeta / .sema.json contracts for AI agents
kova inspect deps --capabilities --format=json
kova lint --ai-hints ./...
```
