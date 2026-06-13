#!/usr/bin/env bash
# PreToolUse hook for the Bash tool.
# Receives tool input as JSON on stdin; exit code 2 blocks the command
# and feeds the stderr message back to Claude.

INPUT="$(cat)"

# Extract the command string (prefer jq; fall back to a grep approximation)
if command -v jq >/dev/null 2>&1; then
  CMD="$(printf '%s' "$INPUT" | jq -r '.tool_input.command // empty')"
else
  CMD="$(printf '%s' "$INPUT" | grep -o '"command"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1)"
fi

deny() {
  echo "BLOCKED by .claude/hooks/block-destructive.sh: $1" >&2
  echo "If this is genuinely intended, the human must run it manually." >&2
  exit 2
}

case "$CMD" in
  *"push --force"*|*"push -f"*)        deny "force push" ;;
  *"reset --hard"*)                    deny "hard reset (discards work)" ;;
  *"clean -fd"*|*"clean -fdx"*)        deny "git clean (deletes untracked files)" ;;
  *"rm -rf /"*|*"rm -rf ~"*)           deny "recursive delete of / or ~" ;;
  *"branch -D"*)                       deny "force branch delete" ;;
  *"checkout -- ."*|*"restore ."*)     deny "bulk discard of working changes" ;;
  *"--no-verify"*)                     deny "bypassing git hooks" ;;
esac

exit 0
