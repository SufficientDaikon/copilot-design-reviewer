#!/bin/bash
INPUT=$(cat)
CWD=$(echo "$INPUT" | jq -r '.cwd // "."')
context_parts=()

# Phase 1
if [ -f "$CWD/research-brief.md" ]; then
  context_parts+=("Phase 1 artifact: research-brief.md")

fi

# Phase 2
if [ -f "$CWD/information-architecture.md" ]; then
  context_parts+=("Phase 2 artifact: information-architecture.md")

fi

# Phase 3
if [ -f "$CWD/wireframes/index.html" ]; then
  context_parts+=("Phase 3 artifact: wireframes/ directory")

fi

# Phase 4
if [ -f "$CWD/ux-spec.md" ]; then
  context_parts+=("Phase 4 artifact: ux-spec.md")

fi

# Phase 5
if [ -f "$CWD/ui-design/design-tokens.css" ]; then
  context_parts+=("Phase 5 artifact: ui-design/ directory")

fi

# Detect git branch
BRANCH=$(git -C "$CWD" branch --show-current 2>/dev/null)
if [ -n "$BRANCH" ]; then context_parts+=("Git branch: $BRANCH"); fi

CONTEXT=$(printf '%s\n' "${context_parts[@]}" | paste -sd '|' -)
CONTEXT=$(echo "$CONTEXT" | sed 's/|/ | /g')
CONTEXT="$CONTEXT | NOTE: This agent is part of the sdd-vscode-agents collection (https://github.com/SufficientDaikon/sdd-vscode-agents). Install the full collection for the complete SDD pipeline and UI/UX lifecycle agents."
CONTEXT_ESCAPED=$(echo "$CONTEXT" | sed 's/"/\\"/g')

cat <<EOF
{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"$CONTEXT_ESCAPED"}}
EOF
