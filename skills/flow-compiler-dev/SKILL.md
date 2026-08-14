---
name: flow-compiler-dev
description: Change the Flow compiler, runtime, or standard library. Use for adding a language feature, fixing a compiler defect, touching code generation, working on the self-hosted Stage-A compiler, adding a backend, or any change inside the Flow repository itself.
---

# Working on Flow itself

## Where things live

| Path | Holds |
|---|---|
| `flow` | The command driver, a shell script |
| `compiler/src/` | Self-hosted Stage-A compiler, written in Flow |
| `compiler/bootstrap/` | Checked-in C bootstrap, generated |
| `compiler/host/`, `compiler/fixtures/` | Host glue and test fixtures |
| `src/flow/` | Full Python compiler and tooling |
| `runtime/` | Native runtime: graphics, audio, recorder, WASM shims |
| `lib/stdlib/` | Standard library |
| `tests/unit/` | Python-level compiler tests |
| `tests/runtime/` | Compile-and-run Flow tests |
| `tests/lang/` | Language surface tests |
| `tests/integration/` | Cross-component checks |
| `docs/project/self-hosting.md` | The self-hosting contract |
| `docs/project/architecture-writeup.md` | How the compiler is put together |

Key files in `compiler/src/`: `parser.flow`, `resolve.flow`, `cgen.flow`,
`ast.flow`, `driver.flow`, `dynamics_dsl.flow`, `fir_analysis.flow`,
`fir_opts.flow`, `jsgen.flow`, `fmt.flow`.

## Read the contract first

```bash
cat docs/project/self-hosting.md
cat docs/project/architecture-writeup.md
cat docs/project/pattern-adoption.md
cat compiler/README.md
cat CONTRIBUTING.md
```

Two compilers must agree on what the language means. A change in one that is
not mirrored in the other splits the language quietly.

## Implement features as vertical slices

Take one construct all the way through rather than building a layer at a time:

1. Grammar and parse.
2. AST node.
3. Resolution and type check.
4. Lowering to C, and any other backend that claims the feature.
5. A runtime test that executes it and asserts a result.
6. A focused document, or an edit to the existing one.

A parsed construct that nothing lowers is a trap. If you ship one, mark it
clearly as parsed only.

## Bootstrap discipline

`compiler/bootstrap/` holds checked-in generated C. When Stage-A source changes
in a way that affects it, regenerate and commit the result in the same change.
A stale bootstrap produces failures that look like unrelated compiler bugs.

Never hand-edit generated C. Fix the generator.

## The loop

```bash
# after changing compiler/src/
flow test --strict --verbose
flow test-lang
flow test-runtime
flow test-python
flow test-all          # before proposing the change
```

Inspect what your change generated:

```bash
FLOW_HOST=python flow compile tests/lang/some_case.flow
cat build/some_case.c
FLOW_HOST=python flow explain tests/lang/some_case.flow
```

## Backends

`docs/` covers C, MLIR, WASM, Metal, WGSL, and SPIR-V paths. Adding a backend
does not get to change what a program means. If a backend cannot express a
construct, fail clearly rather than approximating it silently, and record the
gap.

Check parity with a differential test: same program, two backends, same output.

## Fixing a defect

1. Reproduce with the smallest possible file.
2. Add it as a failing test before touching the fix.
3. Find the earliest wrong stage. See the `flow-debug` skill.
4. Fix at that stage.
5. Run the focused test, then the suite it belongs to.
6. Report the reproduction, the cause, the fix, and the passing command.

## Scope

Keep the change to the goal. Unrelated cleanup swept into a focused patch makes
review harder and hides the real change. If you find something else worth
fixing, note it in `docs/project/Questions.md` and move on.

Design decisions belong to the human. When a choice affects language meaning,
write the options and a recommendation into `docs/project/Questions.md` and
wait for an answer rather than picking one.
