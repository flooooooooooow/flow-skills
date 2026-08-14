---
name: flow-stdlib
description: Find existing Flow standard library and example code before writing new code. Use whenever you are about to write a helper function, need to know whether Flow already has something, or want to know which module covers a domain.
---

# Search before you write

Flow ships around seventy standard library modules and several hundred worked
examples. The project's own record is that its most useful changes replaced
private helpers with shared ones. Look first.

## The three searches

```bash
# 1. Does a function like this exist?
grep -rn --include='*.flow' "function name_you_want" lib/stdlib/ examples/

# 2. What does this module offer?
grep -n "^export function\|^function\|^struct\|^const" lib/stdlib/math.flow

# 3. Who already does this thing?
grep -rln --include='*.flow' "evolves as" examples/
```

Or use the packaged tool, which does all three:

```bash
flow-find sample_rate
flow-find "evolves as"
```

## The map

| Domain | Modules |
|---|---|
| Core | `math`, `array`, `string`, `text`, `slice`, `vec`, `collections`, `option`, `result` |
| Numerics | `blas`, `tensor`, `bigint`, `checked_arith`, `fmm2d`, `psychstats`, `units_si` |
| Evolution | `dynamics.flow` and `dynamics/` (state space, GA, WFC, solvers) |
| Learning | `autodiff`, `autodiff_reverse`, `nn`, `ml_nn`, `ml_opt`, `nn_autogen` |
| Graphics | `gfx`, `text`, `font`, `gif`, `render3d`, `ui`, `ui2d`, `ui_layout`, `sdl2`, `vulkan*` |
| Audio | `audio.flow`, `audio/` (24 modules), `dsp` |
| GPU | `gpu_kernels`, `gpu_memory`, `gpu_sim`, `gpu_gradients` |
| Systems | `memory`, `posix`, `process`, `sys_info`, `time`, `concurrent`, `async`, `net` |
| Domain | `circuit`, `spice`, `rf`, `planet`, `procgen`, `automata`, `srir`, `crypto` |
| Interop | `python_embed`, `logpkg`, `experiment`, `ai` |

`ls lib/stdlib/` for the current list. This table goes stale; the directory does
not.

## Import syntax

```flow
import "stdlib/math.flow"
import "stdlib/audio/oscillators.flow"
import "stdlib/dynamics/state_space.flow"
```

Quoted paths rooted at `stdlib/`, which resolves to `lib/stdlib/` in the
checkout. Functions a module means to expose are marked `export function`.

## Examples are the second library

```bash
ls examples/
```

`basics`, `evolution`, `dynamics`, `effects`, `games`, `graphics`, `audio`,
`dsp`, `ml`, `ai`, `neuro`, `morphogenesis`, `evoleco`, `planet`, `procgen`,
`circuits`, `rf`, `physics`, `numerical`, `linalg`, `stats`, `crypto`, `net`,
`concurrency`, `systems`, `interop`, `wasm`, `gpu`, `threed`, `ui`, `data`,
`compilers`, `verify`, `book`, `bench`, `demos`.

Most shipped examples end with self-checks that return a distinct code per
failure. Copy that habit; it turns an example into a test.

## When nothing exists

Write the smallest helper that solves the case at hand, put it next to the code
that uses it, and say in your report that you searched and found nothing. If
the same helper shows up a second time, that is the moment to propose moving it
into `lib/stdlib/`.

Do not add a language construct to remove one repeated line.
