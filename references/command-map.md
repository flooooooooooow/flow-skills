# Flow command map

Goal to command. Confirm the current surface with `flow help`, which is the
executable truth. This table is a starting point.

From a source checkout the command is `./flow`. From a Homebrew install it is
`flow`.

---

## Hosts and backends

| Want | Command |
|---|---|
| Stage-A core, fast | `flow run f.flow` |
| Full language | `FLOW_HOST=python flow run f.flow` |
| MLIR CPU backend | `FLOW_HOST=python flow run f.flow --backend=mlir` |
| Pick host by env | `FLOW_HOST=flowc\|python\|auto` |
| Pick backend by env | `FLOW_CPU_BACKEND=c\|mlir` |

## Build and run

| Want | Command |
|---|---|
| Compile and run | `flow run f.flow` |
| Compile only | `flow compile f.flow` |
| Show clang flags | `flow compile f.flow --show-flags` |
| Format | `flow fmt f.flow` |
| Explain the compilation plan | `flow explain f.flow` |
| Interactive REPL | `flow repl` |
| List shipped examples | `flow examples` |

## Graphics and audio

| Want | Command |
|---|---|
| Native window | `flow gfx f.flow` |
| SDL2 window | `flow window f.flow` |
| Headless record to frames | `flow record f.flow --frames 200` |
| Record to GIF | `flow record f.flow --frames 200 --gif out.gif` |
| Scripted input | `flow record f.flow --keys SPEC` |
| Metal fill shader | `flow shader f.flow` |
| Vulkan demos | `flow demo vulkan basic` |
| Audio backend | `flow audio f.flow` |
| Audio compile only | `flow compile-audio f.flow` |

## Other targets

| Want | Command |
|---|---|
| WebAssembly plus a page | `flow wasm f.flow --backend=c --out build/wasm` |
| Emit MLIR | `flow mlir f.flow --optimize` |
| Compile via MLIR and run | `flow mlir-run f.flow` |
| JIT | `flow jit f.flow` |
| FIR-G graph and analyses | `flow fir-g f.flow --opts` |
| GPU kernels as Metal | `flow gpu f.flow` |
| ML workloads | `flow ml run f.flow`, `flow ml bench f.flow` |
| Python wheel | `flow python f.flow` |

## Testing

| Want | Command |
|---|---|
| Focused tests, strict | `flow test --strict --verbose` |
| Transpile only, fastest | `flow test --tier1` |
| Compile and execute | `flow test-runtime` |
| Language surface | `flow test-lang` |
| Python unit tests | `flow test-python` |
| MLIR, needs LLVM | `flow test-mlir` |
| GPU | `flow test-gpu` |
| Interop | `flow test-interop` |
| Everything | `flow test-all` |
| With sanitizers | `flow test --sanitize=ub,asan,tsan` |

## Safety

| Want | Command |
|---|---|
| Print safety flags | `flow show-flags --profile=safety` |
| Build under the safety profile | `FLOW_PROFILE=safety flow compile f.flow` |
| MISRA or CERT scan | `flow analyze build/f.c --standard=misra-c-2024` |
| Fail the build on a violation | add `--fail-on-violation` |
| Sanitizers on a run | `flow run f.flow --sanitize=ub,asan,tsan` |
| Debug build, optional debugger | `flow debug f.flow --break main` |

## Projects and packages

| Want | Command |
|---|---|
| New project | `flow init name` |
| Add a dependency | `flow add name`, `flow add name@^1.0`, `--git`, `--path` |
| Install dependencies | `flow pkg install` |
| Build | `flow build` |
| Build with native sources | `flow build-native` |
| Clean | `flow clean` |
| Search the registry | `flow search query` |
| Package info | `flow info name` |
| Publish locally | `flow publish` |
| Install LLVM tooling | `flow setup` |

## Environment variables

| Variable | Does |
|---|---|
| `FLOW_HOST` | `flowc`, `python`, or `auto` |
| `FLOW_CPU_BACKEND` | `c` or `mlir` |
| `FLOW_PROFILE=safety` | Adds `-Werror` and the safety flags |
| `FLOW_STRICT_EFFECTS=1` | Abort on an unhandled effect operation |
| `FLOW_UBSAN=1`, `FLOW_ASAN=1`, `FLOW_TSAN=1` | Individual sanitizers |
| `FLOW_SANITIZE=ub,asan,tsan` | Several at once |
| `FLOW_HOME` | Where this pack's tools look for the checkout |

Build output lands under `$FLOW_HOME/build/`. Recorded frames land under
`$FLOW_HOME/build/frames_<name>/`.
