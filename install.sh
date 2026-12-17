#!/bin/sh
# Sensible Engineering: install into the current project.
#   sh install.sh             install
#   sh install.sh --remove    uninstall (leaves DECISIONS.md, which is yours)
# Or:  curl -fsSL <raw-url>/install.sh | sh
set -eu

RAW="${SENSIBLE_RAW:-https://raw.githubusercontent.com/Parthkomalwad/sensible-engineering/main}"
HERE="$(cd "$(dirname "$0")" 2>/dev/null && pwd || pwd)"
LINE='Follow SENSIBLE.md on every turn. It sets your pace, reply length and scope.'
TARGETS="AGENTS.md CLAUDE.md GEMINI.md .github/copilot-instructions.md"

if [ "${1:-}" = "--remove" ]; then
  for f in $TARGETS; do
    [ -f "$f" ] || continue
    grep -vxF "$LINE" "$f" | grep -vxF '@SENSIBLE.md' > "$f.tmp" || true
    mv "$f.tmp" "$f"
  done
  rm -f SENSIBLE.md
  echo "Removed. DECISIONS.md kept: it's yours."
  exit 0
fi

# 1. The behaviour file
if [ -f "$HERE/SENSIBLE.md" ] && [ "$HERE" != "$(pwd)" ]; then
  cp "$HERE/SENSIBLE.md" SENSIBLE.md
elif [ ! -f SENSIBLE.md ]; then
  curl -fsSL "$RAW/SENSIBLE.md" -o SENSIBLE.md
fi

# 2. The decision log
[ -f DECISIONS.md ] || printf '# Decisions\n<!-- date | what | why (in your words) -->\n' > DECISIONS.md

# 3. Point each agent's own file at it (one line, added once)
add() {
  [ -f "$1" ] || return 0
  grep -qxF "$2" "$1" || printf '\n%s\n' "$2" >> "$1"
}
[ -f AGENTS.md ] || printf '# Agent instructions\n' > AGENTS.md   # Codex, Cursor and most others
[ -f CLAUDE.md ] || printf '@AGENTS.md\n' > CLAUDE.md              # Claude Code
add AGENTS.md "$LINE"
add CLAUDE.md "@SENSIBLE.md"
add GEMINI.md "$LINE"
add .github/copilot-instructions.md "$LINE"

echo "Sensible Engineering is on. Read SENSIBLE.md (one page) and make it yours."
echo "Undo any time: sh install.sh --remove"
