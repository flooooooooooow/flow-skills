# Flow error map

Message to cause to fix.

---

## Host and toolchain

| Message | Cause | Fix |
|---|---|---|
| `flowc emit failed (Stage-A subset?). Use FLOW_HOST=python for full language.` | The program uses something outside the Stage-A subset, most often `println`, a `flow` block, an `effect`, or generics | `FLOW_HOST=python flow run f.flow`, or `export FLOW_HOST=python` |
| `stage_a_driver_flow: parse failed` followed by an offset | Same cause. The offset is a byte position in the source | As above |
| `command not found: flow` | Not installed, or you are outside a source checkout | `brew install flooooooooooow/flow/flow`, or use `./flow` inside the checkout |
| `clang: command not found` | No C toolchain | `xcode-select --install`, or `apt install build-essential` |
| `ModuleNotFoundError` from the Python host | Missing Python dependencies | `pip3 install -r requirements.txt` in the checkout |
| An MLIR command fails immediately | LLVM not installed | `flow setup` |
| `emcc: command not found` | Emscripten missing for a WASM build | Install Emscripten and re-source its environment |

## Compile

| Message | Cause | Fix |
|---|---|---|
| Type error under `--strict` | A real mismatch that is a warning by default | Fix the types. Do not drop `--strict` |
| `implicit declaration of function` in generated C | An `extern` was declared in Flow but no C header supplies it | Include the header through the runtime, or declare the full prototype |
| `undefined symbol` at link time | Declared and called but never linked | Check that the mode you ran links that runtime, and pass `--link` where the command supports it |
| A construct compiles but does nothing at runtime | It may be parsed but not lowered | `flow explain f.flow`, then check the tests for that construct |

## Runtime

| Symptom | Cause | Fix |
|---|---|---|
| Effect operations return zero and do nothing | No handler installed for that scope | Wrap the calls in `handle E with C { }`. Run with `FLOW_STRICT_EFFECTS=1` to abort instead of falling back |
| Segmentation fault | Bad pointer, out-of-bounds array, or a lifetime error | Rerun with `--sanitize=ub,asan` |
| NaN appears in a simulation | Step size too large, a division by zero, or a feedback gain above one | Halve `dt`, guard the divisor, clamp the feedback |
| A `when` event fires slightly late | Zero crossing is detected at step granularity, giving O(dt) error | Shrink `dt`, or solve the crossing by hand as `examples/evolution/bouncing_ball.flow` does |
| The window never appears | Headless environment | `flow record f.flow --frames N --gif out.gif` |
| A recorded GIF is shorter than the frame count | The recorder writes what was presented and the encoder may drop frames | Read the two numbers the recorder prints |
| Nothing happens for twenty seconds | Normal on a first build. Flow is producing a native binary | Wait |
| Your change had no effect | You edited generated C under `build/`, which is regenerated every build | Change the Flow source or the generator |

## Numerical

| Symptom | Likely cause |
|---|---|
| The answer changes when you halve `dt` | The step size was too large |
| A conserved quantity drifts | The integration or the model is wrong |
| A training loss falls but the model is wrong | The gradient is wrong. Check against a finite difference |
| Two backends disagree | A parity gap. Reduce to a minimal case and report it |

## Meaning of the exit code

`main` returns `i32`. Zero is success. The house style is a distinct non-zero
code per failed check, printed alongside a `FAIL:` line, so a CI failure names
the broken check without a log dive.
