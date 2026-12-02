#!/usr/bin/env bash
# Run a concise multi-model PR diversity review (Claude Code + Mistral Vibe)
# over any git diff range (excluding generated src/html.h, lockfiles, and PNGs).
#
# Usage:
#   ./scripts/multi-agent-review.sh [git-range] [output-md-path]
# Example:
#   ./scripts/multi-agent-review.sh 516a822..HEAD /tmp/review.md

set -euo pipefail

RANGE="${1:-HEAD~1..HEAD}"
OUT_FILE="${2:-}"

DIFF_TMP="$(mktemp)"
PROMPT_TMP="$(mktemp)"
CLAUDE_TMP="$(mktemp)"
VIBE_TMP="$(mktemp)"
trap 'rm -f "$DIFF_TMP" "$PROMPT_TMP" "$CLAUDE_TMP" "$VIBE_TMP"' EXIT

git diff "$RANGE" -- \
  'src/' 'html/src/' 'CMakeLists.txt' \
  ':!src/html.h' > "$DIFF_TMP"

if [ ! -s "$DIFF_TMP" ]; then
  git diff "$RANGE" -- \
    ':!src/html.h' \
    ':!html/yarn.lock' \
    ':!tests/visual/package-lock.json' \
    ':!tests/visual/__screenshots__/**' > "$DIFF_TMP"
fi

if [ ! -s "$DIFF_TMP" ]; then
  echo "No reviewable source diff in range: $RANGE" >&2
  exit 0
fi

cat > "$PROMPT_TMP" <<EOF
You are doing a concise, high-signal code review for Viaalink's maintained ttyd fork (git range: ${RANGE}).
Review ONLY the diff below. Do NOT call any tools or inspect files — answer directly from the diff.
Output at most 8 bullet points covering:
1. Security or memory-safety bugs (if any)
2. Regressions or subtle edge cases (C, TypeScript/xterm.js, CMake)
3. Concrete verdict: APPROVE, APPROVE WITH MINOR NOTES, or REQUEST CHANGES

If everything looks solid, say so concisely — do not invent nitpicks.

\`\`\`diff
$(head -c 18000 "$DIFF_TMP")
\`\`\`
EOF

run_claude() {
  if command -v claude >/dev/null 2>&1; then
    if ! timeout 90 claude -p --tools "" < "$PROMPT_TMP" > "$CLAUDE_TMP" 2>&1; then
      printf '\n_Claude review exited non-zero or timed out._\n' >> "$CLAUDE_TMP"
    fi
  else
    echo "_claude CLI not installed on this machine._" > "$CLAUDE_TMP"
  fi
}

run_vibe() {
  if command -v vibe >/dev/null 2>&1; then
    local prompt_text
    prompt_text="$(cat "$PROMPT_TMP")"
    if ! timeout 90 vibe -p "$prompt_text" --output text --max-turns 1 --agent ask > "$VIBE_TMP" 2>&1; then
      printf '\n_Vibe review exited non-zero or timed out._\n' >> "$VIBE_TMP"
    fi
  else
    echo "_vibe CLI not installed on this machine._" > "$VIBE_TMP"
  fi
}

run_claude &
PID_C=$!
run_vibe &
PID_V=$!

wait "$PID_C" || true
wait "$PID_V" || true

REPORT=$(cat <<EOF
# Multi-Agent PR Diversity Review (\`${RANGE}\`)

## Claude Code Review
$(cat "$CLAUDE_TMP")

---

## Mistral Vibe Review
$(cat "$VIBE_TMP")
EOF
)

if [ -n "$OUT_FILE" ]; then
  printf '%s\n' "$REPORT" > "$OUT_FILE"
  echo "Wrote multi-agent review to $OUT_FILE"
else
  printf '%s\n' "$REPORT"
fi
