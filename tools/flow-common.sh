#!/usr/bin/env bash
# Shared helpers for the flow-skills tools.

set -uo pipefail

# Resolve the Flow checkout. Order: $FLOW_HOME, ~/flow, the parent of whatever
# `flow` resolves to on the path.
flow_home() {
    if [ -n "${FLOW_HOME:-}" ] && [ -d "$FLOW_HOME" ]; then
        printf '%s\n' "$FLOW_HOME"
        return 0
    fi
    if [ -f "$HOME/flow/flow.toml" ]; then
        printf '%s\n' "$HOME/flow"
        return 0
    fi
    local bin
    bin="$(command -v flow 2>/dev/null || true)"
    if [ -n "$bin" ]; then
        local real dir
        real="$(cd "$(dirname "$bin")" && pwd)"
        dir="$(dirname "$real")"
        if [ -d "$dir/lib/stdlib" ]; then
            printf '%s\n' "$dir"
            return 0
        fi
    fi
    return 1
}

# The command that runs Flow. Prefers a checkout's ./flow, falls back to PATH.
flow_bin() {
    local home
    if home="$(flow_home)" && [ -x "$home/flow" ]; then
        printf '%s\n' "$home/flow"
        return 0
    fi
    command -v flow 2>/dev/null && return 0
    return 1
}

say()  { printf '%s\n' "$*"; }
ok()   { printf '  ok    %s\n' "$*"; }
warn() { printf '  warn  %s\n' "$*"; }
bad()  { printf '  FAIL  %s\n' "$*"; }
