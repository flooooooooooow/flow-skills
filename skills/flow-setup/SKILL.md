---
name: flow-setup
description: Install the Flow programming language, verify the toolchain, and fix a broken Flow environment. Use when Flow is not installed, when `flow` is not found, when a first program fails to build, when the C compiler or Python host is missing, or when the user is starting from nothing.
---

# Setting up Flow

Get from a bare machine to a program that runs, and prove it.

## Check what is already there

Run the packaged tool first. It checks everything below in one pass.

```bash
flow-doctor
```

If `flow-doctor` is not on the path, do the checks by hand:

```bash
flow version || ./flow version     # is Flow installed
cc --version                        # is there a C compiler
python3 --version                   # is there a Python host
echo "FLOW_HOST=${FLOW_HOST:-unset}"
```

## Install Flow

macOS, with Homebrew:

```bash
brew tap flooooooooooow/flow
brew install flow
flow version
```

From source, which also gets the examples and tests:

```bash
git clone https://github.com/flooooooooooow/flow.git
cd flow
./flow version
```

From source the command is `./flow`, run from inside the checkout. Set
`FLOW_HOME` to that directory so the tools in this pack can find the standard
library and examples:

```bash
export FLOW_HOME="$HOME/flow"
```

## Install the build tools

Flow compiles to C and then to a native binary, so a C compiler is required.

macOS:

```bash
xcode-select --install
```

Debian or Ubuntu:

```bash
sudo apt install build-essential python3
```

## Set the compiler host

This is the step people miss.

| Host | Command | Covers |
|---|---|---|
| `flowc` (default) | `flow run f.flow` | Functions, structs, fixed arrays, pointers, loops, basic `match`, `extern` |
| `python` | `FLOW_HOST=python flow run f.flow` | Everything, including `println`, effects, `flow` blocks, generics, MLIR, GPU |

`println` is outside the Stage-A subset, so almost every beginner program needs
the Python host. Recommend setting it permanently:

```bash
echo 'export FLOW_HOST=python' >> ~/.zshrc   # or ~/.bashrc
source ~/.zshrc
```

## Prove it works

```bash
cat > /tmp/flow_smoke.flow <<'EOF'
function main() -> i32 {
    println("Hello, Flow!")
    return 0
}
EOF

FLOW_HOST=python flow run /tmp/flow_smoke.flow
```

Expected tail:

```
Hello, Flow!
✅ Program finished
Exit code: 0
```

The first build takes roughly twenty seconds. That is the C toolchain doing
real work, not a hang.

## Optional pieces

| Want | Install |
|---|---|
| MLIR backend, JIT | `flow setup` installs LLVM tooling; then `--backend=mlir` |
| Graphics on Linux or Windows | SDL2 development packages |
| Editor support | `flow lsp`, plus the VS Code extension from the main repository |
| A project rather than a loose file | `flow init myproject`, then `flow build` |

## Diagnosis table

| Symptom | Cause | Fix |
|---|---|---|
| `command not found: flow` | Not installed, or source checkout | Install with Homebrew, or use `./flow` inside the checkout |
| `flowc emit failed (Stage-A subset?)` | Program needs the full language | Prefix `FLOW_HOST=python` |
| `clang: command not found` | No C compiler | Install the build tools above |
| `ModuleNotFoundError` on the Python host | Python dependencies missing | `pip3 install -r requirements.txt` inside the checkout |
| Builds land somewhere unexpected | Output goes to `$FLOW_HOME/build/` | Look there, and use `--out` where a command supports it |

## Report back

Give the user the exact command that worked, its real output, and the host that
was used. If you changed a shell profile, say which file and which line.
