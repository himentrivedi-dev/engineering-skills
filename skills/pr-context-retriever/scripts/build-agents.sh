#!/usr/bin/env bash
# Generate the self-contained subagent files from SKILL.md (body) + platform frontmatter.
# Usage: scripts/build-agents.sh   (run from anywhere)
set -euo pipefail
dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

body="$(awk 'BEGIN{n=0} /^---[[:space:]]*$/ && n<2 {n++; next} n>=2 {print}' "$dir/SKILL.md")"
[ -n "$body" ] || { echo "empty body: check SKILL.md frontmatter" >&2; exit 1; }

printf '%s\n' "$(cat "$dir/templates/copilot.frontmatter.md")" "$body" > "$dir/templates/pr-context-retriever.agent.md"
printf '%s\n' "$(cat "$dir/templates/claude.frontmatter.md")"  "$body" > "$dir/templates/pr-context-retriever.claude.md"
echo "Built templates/pr-context-retriever.agent.md and templates/pr-context-retriever.claude.md"
