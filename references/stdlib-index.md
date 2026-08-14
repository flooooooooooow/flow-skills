# Flow standard library index

Generated from `lib/stdlib/` by `tools/gen-stdlib-index`. Regenerate after
pulling the main repository.

Import with a quoted path rooted at `stdlib/`:

```flow
import "stdlib/math.flow"
import "stdlib/audio/oscillators.flow"
import "stdlib/dynamics/state_space.flow"
```

Functions a module means to expose are marked `export function`. To see what
one offers:

```bash
grep -n "^export function" lib/stdlib/math.flow
```

The function count below includes internal helpers, so treat it as a size
signal rather than an API surface.

---

| Module | Functions | First line of the file |
|---|---|---|
| `stdlib/ai.flow` | 37 | Flow stdlib: game-AI trainers. |
| `stdlib/array.flow` | 1 | Sum the first `size` elements of an f32 array. |
| `stdlib/async.flow` | 16 | Async primitives via algebraic effects |
| `stdlib/audio/clock.flow` | 44 | Audio Clock Module - BPM, Tempo, and Timing |
| `stdlib/audio/control.flow` | 4 | Audio Control Utilities |
| `stdlib/audio/delay.flow` | 19 | Audio Delay Module |
| `stdlib/audio/delay_line.flow` | 8 | Delay Line (F32) with Real Buffer Storage |
| `stdlib/audio/effects.flow` | 38 | Audio Effects Module - Common Effects Processors |
| `stdlib/audio/envelopes.flow` | 28 | Audio Envelopes Module |
| `stdlib/audio/filters.flow` | 26 | Audio Filters Module |
| `stdlib/audio/gpu.flow` | 7 | Audio GPU Acceleration (Scaffold) |
| `stdlib/audio/graph.flow` | 10 | Audio Graph Helpers (High-Level) |
| `stdlib/audio/graph_bus.flow` | 9 | Audio Graph with Buses (Parallel Routing) |
| `stdlib/audio/graph_scheduler.flow` | 7 | Audio Graph Scheduler |
| `stdlib/audio/io.flow` | 14 | Audio I/O Module (Real-Time) |
| `stdlib/audio/lattice_allpass.flow` | 12 | Many-pole lattice all-pass — Schur reflections, fast per-sample modulation |
| `stdlib/audio/livecode.flow` | 31 | Livecode Module - Ultra-Easy Audio Programming |
| `stdlib/audio/notation.flow` | 16 | Musical Notation Module - Load Music from Files |
| `stdlib/audio/oscillators.flow` | 25 | Audio Oscillators Module |
| `stdlib/audio/processor.flow` | 11 | Audio Processor Module |
| `stdlib/audio/safety.flow` | 59 | Audio Safety Module |
| `stdlib/audio/scales.flow` | 54 | Music Theory Module - Scales, Chords, and Note Helpers |
| `stdlib/audio/simd.flow` | 6 | Audio SIMD Helpers |
| `stdlib/audio/sink.flow` | 9 | Audio Sink: one output target, device or file |
| `stdlib/audio/synth.flow` | 12 | Synth Presets Module - Ready-to-Use Instruments |
| `stdlib/audio/verify.flow` | 19 | Offline render verification: how CI listens to audio without a sound card. |
| `stdlib/audio/wav.flow` | 19 | WAV File I/O (32-bit IEEE float PCM) |
| `stdlib/audio.flow` | 43 | Audio Module - Core Types and Operations |
| `stdlib/autodiff.flow` | 65 | FLOW Automatic Differentiation Library |
| `stdlib/autodiff_reverse.flow` | 14 | Reverse-Mode Automatic Differentiation Helpers |
| `stdlib/automata.flow` | 51 | automata: a cellular-automaton framework. |
| `stdlib/bigint.flow` | 19 | Big integer support for Project Euler (#252). |
| `stdlib/blas.flow` | 21 | BLAS/LAPACK bindings via Apple Accelerate (or OpenBLAS on Linux) |
| `stdlib/checked_arith.flow` | 9 | Checked / saturating / wrapping integer arithmetic (#275). |
| `stdlib/circuit.flow` | 57 | MODIFIED NODAL ANALYSIS: a small circuit simulator core, in Flow. |
| `stdlib/collections.flow` | 32 | FLOW Collections Standard Library |
| `stdlib/concurrent.flow` | 88 | FLOW Concurrency Standard Library |
| `stdlib/crypto.flow` | 3 | Cryptographic primitives (FFI to platform or bundled implementations) |
| `stdlib/dsp.flow` | 17 | DSP Pipeline Module |
| `stdlib/dynamics/attractor.flow` | 6 | Attractors & nonlinear flows (indexed vector fields + RK4) |
| `stdlib/dynamics/core.flow` | 7 | Dynamical system DSL types (declarative struct syntax) |
| `stdlib/dynamics/ga.flow` | 4 | Genetic algorithm for feedback gain search |
| `stdlib/dynamics/ga_analysis.flow` | 6 | GA + dynamical systems unified analysis |
| `stdlib/dynamics/gramian.flow` | 4 | Controllability / observability Gramians (finite & infinite horizon) |
| `stdlib/dynamics/linalg.flow` | 17 | Dynamics linear algebra (f64, caller-provided buffers) |
| `stdlib/dynamics/lqr.flow` | 5 | Discrete LQR helpers (pattern-adoption #162). |
| `stdlib/dynamics/pde.flow` | 4 | PDE helpers (pattern-adoption #163). |
| `stdlib/dynamics/portrait.flow` | 3 | Phase-portrait trail helpers (pattern-adoption #165). |
| `stdlib/dynamics/schur_lattice.flow` | 8 | Schur / lattice / orthogonal-colligation route for all-pass synthesis |
| `stdlib/dynamics/state_space.flow` | 8 | State-space simulation, controllability, transformations |
| `stdlib/dynamics/wfc.flow` | 10 | Wave Function Collapse (constraint propagation on tile grids) |
| `stdlib/dynamics/wfc_ga_coupling.flow` | 7 | GA + WFC coupled guidance for state-space evolution |
| `stdlib/dynamics.flow` | 1 | Flow Dynamical Systems Standard Library |
| `stdlib/experiment.flow` | 79 | experiment: running behavioural and psychophysical experiments in Flow. |
| `stdlib/fmm2d.flow` | 64 | fmm2d: Carrier-Greengard-Rokhlin adaptive Fast Multipole Method in 2D. |
| `stdlib/font.flow` | 7 | Bitmap font: 5x7 glyphs for printable ASCII (32..126). |
| `stdlib/gfx.flow` | 13 | gfx: explicit native graphics API (macOS / Linux SDL2 / Windows) |
| `stdlib/gif.flow` | 13 | GIF89a animated encoder, pure Flow. Writes an infinite-loop animation |
| `stdlib/gpu_gradients.flow` | 8 | GPU gradient kernels (manual reverse-mode building blocks) |
| `stdlib/gpu_kernels.flow` | 4 | GPU kernels for ML workloads (Metal/CUDA codegen via @gpu) |
| `stdlib/gpu_memory.flow` | 31 | First-class GPU / unified memory |
| `stdlib/gpu_sim.flow` | 30 | GPU simulation layer (CPU-backed) to model DeviceContext/Queue/Buffer/Layouts. |
| `stdlib/io.flow` | 1 |  |
| `stdlib/keys.flow` | 0 | Keyboard constants for gfx programs. |
| `stdlib/logpkg.flow` | 1 | Minimal logging package for tests/examples. |
| `stdlib/math.flow` | 18 | Math Module - Exported functions and constants |
| `stdlib/memory.flow` | 44 | Manual memory management — real libc heap (C backend) |
| `stdlib/memory_simple.flow` | 37 | Memory Management Module |
| `stdlib/memory_working.flow` | 37 | Simple Memory Management Module |
| `stdlib/ml_nn.flow` | 16 | ML neural-network building blocks (stdlib) |
| `stdlib/ml_opt.flow` | 5 | ML optimizers (stdlib) |
| `stdlib/net.flow` | 9 | FLOW Networking Standard Library |
| `stdlib/nn.flow` | 24 | Minimal Neural Network utilities (stdlib) |
| `stdlib/nn_autogen.flow` | 1 | Auto-generated backprop for XOR loss (2x2x1) via scripts/tools/grad/flow_grad_flow.py |
| `stdlib/nn_xor_loss_clean.flow` | 4 | XOR loss with helper functions (for cleaner gradient codegen demo) |
| `stdlib/nn_xor_loss_clean_grad.flow` | 2 |  |
| `stdlib/nn_xor_loss_params.flow` | 2 | Input file for codegen: scalar XOR loss over parameters |
| `stdlib/nn_xor_loss_params_grad.flow` | 2 |  |
| `stdlib/option.flow` | 23 | Option Type |
| `stdlib/planet.flow` | 122 | planet: a procedural planet as a system that evolves through time. |
| `stdlib/posix.flow` | 6 | FLOW POSIX Standard Library |
| `stdlib/process.flow` | 4 | Process / host-command helpers |
| `stdlib/procgen.flow` | 16 | procgen: self-contained 2D/3D gradient and value noise for general use. |
| `stdlib/psychstats.flow` | 55 | psychstats: the analysis half of Flow's behavioural-experiment support. |
| `stdlib/python_embed.flow` | 16 | Minimal Python embedding interface (extern-backed) |
| `stdlib/render3d.flow` | 85 | render3d: a software 3D renderer written in Flow. |
| `stdlib/result.flow` | 27 | Result Type |
| `stdlib/rf.flow` | 13 | RF / SDR Module - IQ Samples and Rate-Typed Signals |
| `stdlib/sdl2.flow` | 1 | SDL2 bindings (minimal) |
| `stdlib/slice.flow` | 9 | FLOW Slice Type |
| `stdlib/sorting/core.flow` | 20 | Sorting library: shared core. |
| `stdlib/sorting/gapped.flow` | 3 | Sorting library: gap sequence sorts. |
| `stdlib/sorting/heap.flow` | 10 | Sorting library: the heap family. |
| `stdlib/sorting/merge.flow` | 15 | Sorting library: the merge family. |
| `stdlib/sorting/quadratic.flow` | 8 | Sorting library: the quadratic family. |
| `stdlib/sorting/quick.flow` | 12 | Sorting library: the partitioning family. |
| `stdlib/spice.flow` | 42 | SPICE NETLIST FRONT END: a subset parser that builds stdlib/circuit.flow |
| `stdlib/srir.flow` | 7 |  |
| `stdlib/string.flow` | 3 | FLOW String Utilities |
| `stdlib/sys_info.flow` | 5 | System information helpers (extern-backed) |
| `stdlib/tensor.flow` | 41 | Tensor: N-dimensional array type for neural networks (stdlib) |
| `stdlib/text.flow` | 8 | Text drawing for the gfx backends: blits stdlib/font.flow glyphs as rects. |
| `stdlib/time.flow` | 1 |  |
| `stdlib/ui.flow` | 14 | FLOW Terminal UI Helpers |
| `stdlib/ui2d.flow` | 11 | UI2D: tiny immediate-mode 2D drawing on SDL2 |
| `stdlib/ui_layout.flow` | 21 | Simple UI layout helpers for DSL blocks |
| `stdlib/units_si.flow` | 0 | SI Units Module - Base dimensions and SI-prefixed units |
| `stdlib/vec.flow` | 18 | Flow Standard Library: Vector Types |
| `stdlib/vulkan.flow` | 7 | Vulkan Flow wrapper (macOS + MoltenVK demo bridge) |
| `stdlib/vulkan_abi_renderer.flow` | 13 |  |
| `stdlib/vulkan_renderer.flow` | 17 |  |
