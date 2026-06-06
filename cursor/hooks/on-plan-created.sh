#!/usr/bin/env bash
# postToolUse hook: after CreatePlan completes, inject refinement skill context.
set -euo pipefail

input=$(cat)

emit_context() {
  if command -v jq >/dev/null 2>&1; then
    jq -n --arg ctx "$1" '{ "additional_context": $ctx }'
  else
    node -e "console.log(JSON.stringify({ additional_context: process.argv[1] }))" "$1"
  fi
}

tool_name=""
if command -v jq >/dev/null 2>&1; then
  tool_name=$(echo "$input" | jq -r '.tool_name // .toolName // empty' 2>/dev/null || true)
fi

if [[ -z "$tool_name" ]]; then
  if echo "$input" | grep -qi 'CreatePlan'; then
    tool_name="CreatePlan"
  fi
fi

if [[ "$tool_name" != "CreatePlan" ]]; then
  echo '{}'
  exit 0
fi

emit_context "Plan created via CreatePlan. The user must approve the plan first. Once approved, REQUIRED: read and follow the refinement-for-all-plans skill (~/.cursor/skills/refinement-for-all-plans/SKILL.md or .cursor/skills/refinement-for-all-plans/SKILL.md) and run all 3 refinement iterations (headless brainstorm, LensTemper review, tri-plan merge) before any implementation work. Announce: Running refinement-for-all-plans (3 iterations)."
