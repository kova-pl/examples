# kovar-example

Self-contained workspace demonstrating idiomatic Kovar (`.kova`) across systems protocol parsing, transactional backend services, polyglot data-plane proxies, hermetic CLI tooling, and agent-native UI.

All workspace members align with the Kovar v1.0 world-graded modal `MemManager` kernel (`R1`--`R7`), v0.4.2 unified syntax (`RFC-0012`: single `@annotation` per line, `+` string concatenation, `??` / `?.` / `let ... else`), compiler-verified structured doc contracts (`RFC-0021`), single-file `mod.kova` workspace governance, stackful zero-coloring coroutines, and deterministic simulation testing (`test.sim`).

## Workspace Matrix

| Member | Domain | Core Language & Ecosystem Capabilities |
| :--- | :--- | :--- |
| [`01-modal-islands-and-wire`](./01-modal-islands-and-wire) | **Modal Memory & Zero-Alloc Parsing** | `ArenaIsland` -> `O(1) freeze(move m)` -> `FrozenIsland`, `m.import(&frozen)` single-RC cross-island retention, `task.scope` lock-free `TempRo` fan-out + `O(chunks) adopt(move child)`, `ref mut` / `ref frozen` / `ref` lattice, `scratch.evacuate`, `SlotMap[Tag, T]`, `@repr(.bitpack_be)` slice matching, `@derive(JsonProject)`, `comptime compile_lexer` DFA |
| [`02-admin-service`](./02-admin-service) | **Transactional Backend Service** | Non-AOP three-layer architecture (`with` ambient slots + Tier-3 `@route`/`@require_role` `comptime` wrappers + `@effects_of` `db.in_tx`), `x.sqlite` WAL, `SecretBytes` redaction, Argon2id + Ed25519 + single-use refresh rotation, `Patch[T]`, `using` / `errdefer`, `ManualClock` & `SimFs` crash-recovery tests |
| [`03-ai-gateway`](./03-ai-gateway) | **Microkernel AI Data Plane** | Capability-restricted data plane (`[.net, .env]`, zero `.fs`/`.proc`), `x.script` `HostRegistry` write-once polyglot binding + `.emit_dts()`, zero-copy `call_with_scoped_bytes` (`detach_array_buffer` UAF guard), dual-mode async bridge (`Promise` vs stack-suspending `Auto-Await`), dual-gated micro-JIT & linear-time Thompson NFA regex, `@no_suspend` Peak-EWMA + `task.race` hedging |
| [`04-safe-pack-cli`](./04-safe-pack-cli) | **Hermetic CLI & Safe Archiver** | Hybrid `mod.kova` (`Mod` + programmable `build()`), zero-`.net` sandbox (`[.fs, .env]`), pure `std.dotenv` (`CommandSubstitutionForbidden`), `x.toml` (`CivilDateTime`), confined `x.yaml` (`ForbiddenTag` + Billion Laughs quotas + `SourceDiag`), formula-safe `std.csv`, streaming `std.compress` (`ZstdCompressor` + `@no_alloc` `lz4_block_compress_into` + PAX `Tar` + confined `Zip`) |
| [`05-ops-console-ui`](./05-ops-console-ui) | **Agent-First Isomorphic Console** | `x.ui` `ReactiveGraph` with `SelectorHandle` (`O(1)` `DIRTY_PAINT` row updates), CJK IME-safe `ComboboxEngine` (`DualFocusChannel` `composing` clobber guard), non-preemptive `ToastQueue`, closed-form `SpringValue` / `CompositeMotion` on `DIRTY_COMPOSITE` (`0` relayout / `0` alloc), `@sensitive` `AgentBridge`, `undo_source(.Agent)`, `SeekableClock` verification |

## Compile-Time & Runtime Guarantees

- **Sub-Second Early Cutoff & Cross-Worktree CAS**: Header-only `.bmeta` contracts remain decoupled from body-inferred `.sema.json` facts and `RFC-0021` `doc_tags`. `mod.kova` compiles to `.kova-cache/graph.bin` (`< 1 ms` `mmap` warm hit) with virtualized `/kova-ws/<pkg>` paths for 100% artifact reuse across Git worktrees.
- **Anti-Rot Architecture Guardrails (`RFC-0021`)**: Structured doc tags (`/// @canon`, `/// @invariant`, `/// @rejected`, `/// @hazard`) bind directly to AST `refs` and `verified_by` test targets (`W1400`--`W1405`), surfacing rejected patterns and safety invariants inside `.sema.json` `diagnostics[].hint` for AI coding agents.
- **Zero-GC Deterministic Tail Latency**: 24-byte German `String`/`Bytes` carry 0% per-object reference counting. Short-lived arenas reset in `O(1)`, multi-core sub-islands merge in `O(chunks)` without object copying, and long-lived read-only topologies share via a single island-level atomic counter.
- **Ambient Capability Confinement**: Each member declares an explicit upper bound in `mod.kova` (`01` grants `[]`, `03` omits `.fs`/`.proc`, `04` omits `.net`, `05` omits `.fs`/`.proc`), enforced statically across transitive dependencies.

## Repository Layout

```text
kovar-example/
├── mod.kova                              # Static workspace manifest & shared dependency pool
├── 01-modal-islands-and-wire/            # Pure compute & wire parsing (capabilities: [])
│   ├── mod.kova
│   ├── src/{main,islands,wire}.kova
│   └── tests/modal_and_wire_test.kova
├── 02-admin-service/                     # Non-AOP HTTP + SQLite RBAC service (capabilities: [.net, .fs, .env])
│   ├── mod.kova
│   ├── src/{main,domain,auth,repo,handlers}.kova
│   └── tests/admin_dst_test.kova
├── 03-ai-gateway/                        # LLM proxy + polyglot script host (capabilities: [.net, .env])
│   ├── mod.kova
│   ├── src/{main,protocol,balancer,plugin_ts,proxy}.kova
│   └── tests/gateway_sim_test.kova
├── 04-safe-pack-cli/                     # Safe config & streaming archiver CLI (capabilities: [.fs, .env] + build fn)
│   ├── mod.kova
│   ├── src/{main,config,packager}.kova
│   └── tests/pack_security_test.kova
└── 05-ops-console-ui/                    # Agent-native x.ui console & spring motion (capabilities: [.net])
    ├── mod.kova
    ├── src/{main,model,view}.kova
    └── tests/console_agent_test.kova
```

## Verification Commands

```bash
# Type-check all workspace members, modal island rules, and RFC-0021 doc_tags references
kova check --workspace --deny lint.doc_tags

# Run unit tests, algebraic inspect() snapshots, fuzz harnesses, and deterministic simulations
kova test --workspace

# Update inline algebraic debug snapshots after intentional model changes
kova test --workspace --update-snapshots

# Inspect package capability graph and .bmeta / .sema.json contracts for AI agents
kova inspect deps --capabilities --format=json
kova lint --ai-hints ./...
```
