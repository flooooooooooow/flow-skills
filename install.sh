#!/usr/bin/env bash
# Install the Flow skills pack.
#
#   ./install.sh              copy skills into ~/.claude/skills, link tools
#   ./install.sh --link       symlink the skills instead, for editing
#   ./install.sh --dry-run    show the plan, change nothing
#   ./install.sh --uninstall  remove what this script installed

set -uo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
BIN_DST="${FLOW_SKILLS_BIN:-$HOME/.local/bin}"
SHARE_DST="$HOME/.local/share/flow-skills"

MODE="copy"
DRY=0
for arg in "$@"; do
    case "$arg" in
        --link)      MODE="link" ;;
        --dry-run)   DRY=1 ;;
        --uninstall) MODE="uninstall" ;;
        -h|--help)   sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *)           echo "unknown option: $arg"; exit 2 ;;
    esac
done

run() {
    if [ "$DRY" = "1" ]; then
        printf '  would: %s\n' "$*"
    else
        "$@"
    fi
}

TOOLS="flow-doctor flow-find flow-check flow-new gen-stdlib-index"

if [ "$MODE" = "uninstall" ]; then
    echo "removing skills from $SKILLS_DST"
    for d in "$SRC"/skills/*/; do
        name="$(basename "$d")"
        [ -e "$SKILLS_DST/$name" ] && run rm -rf "$SKILLS_DST/$name" && echo "  removed $name"
    done
    echo "removing tools from $BIN_DST"
    for t in $TOOLS; do
        [ -e "$BIN_DST/$t" ] && run rm -f "$BIN_DST/$t" && echo "  removed $t"
    done
    [ -e "$SHARE_DST" ] && run rm -rf "$SHARE_DST" && echo "  removed $SHARE_DST"
    echo "done"
    exit 0
fi

echo "Flow skills pack"
echo "  source: $SRC"
echo "  skills: $SKILLS_DST"
echo "  tools:  $BIN_DST"
[ "$DRY" = "1" ] && echo "  (dry run)"
echo ""

# --- skills ---------------------------------------------------------------
run mkdir -p "$SKILLS_DST"
count=0
for d in "$SRC"/skills/*/; do
    name="$(basename "$d")"
    dst="$SKILLS_DST/$name"
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        run rm -rf "$dst"
    fi
    if [ "$MODE" = "link" ]; then
        run ln -s "${d%/}" "$dst"
    else
        run cp -R "${d%/}" "$dst"
    fi
    echo "  skill  $name"
    count=$((count + 1))
done
echo "  $count skill(s)"
echo ""

# --- tools ----------------------------------------------------------------
run mkdir -p "$BIN_DST"
run mkdir -p "$SHARE_DST"
run cp -R "$SRC/templates" "$SHARE_DST/templates" 2>/dev/null || true
run cp "$SRC/tools/flow-common.sh" "$SHARE_DST/flow-common.sh" 2>/dev/null || true

for t in $TOOLS; do
    [ -f "$SRC/tools/$t" ] || continue
    run chmod +x "$SRC/tools/$t"
    run ln -sf "$SRC/tools/$t" "$BIN_DST/$t"
    echo "  tool   $t"
done
run chmod +x "$SRC/tools/flow-common.sh"
echo ""

# --- advice ---------------------------------------------------------------
case ":$PATH:" in
    *":$BIN_DST:"*) ;;
    *)  echo "  $BIN_DST is not on your PATH. Add it:"
        echo "    echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zshrc"
        echo "" ;;
esac

if [ -z "${FLOW_HOST:-}" ]; then
    echo "  FLOW_HOST is unset, so the Stage-A host runs by default and println fails."
    echo "  Set the full-language host:"
    echo "    echo 'export FLOW_HOST=python' >> ~/.zshrc"
    echo ""
fi

if [ -z "${FLOW_HOME:-}" ] && [ ! -d "$HOME/flow" ]; then
    echo "  No Flow checkout at ~/flow. The tools search the standard library and"
    echo "  examples there. If yours lives elsewhere:"
    echo "    echo 'export FLOW_HOME=/path/to/flow' >> ~/.zshrc"
    echo ""
fi

echo "Installed. Check the machine with:"
echo "  flow-doctor"
