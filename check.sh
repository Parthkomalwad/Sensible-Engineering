#!/bin/sh
# Optional guard. The agent can drift; this can't.
# Fails if risky files changed but DECISIONS.md didn't.
# Use in CI or as a pre-push hook:  sh check.sh [base-branch]
set -eu

BASE="${1:-origin/main}"
RISKY="${SENSIBLE_RISKY:-migration|schema|auth|security|payment|\.sql$|package\.json$|requirements\.txt$|go\.mod$|Cargo\.toml$}"

CHANGED="$(git diff --name-only "$BASE"...HEAD)"
HITS="$(printf '%s\n' "$CHANGED" | grep -Ei "$RISKY" || true)"

if [ -n "$HITS" ] && ! printf '%s\n' "$CHANGED" | grep -qx 'DECISIONS.md'; then
  echo "Sensible check: these are hard to undo, but DECISIONS.md wasn't updated:"
  printf '  %s\n' $HITS
  echo "Add one line: what you decided and why, in your words."
  exit 1
fi
echo "Sensible check: ok"
