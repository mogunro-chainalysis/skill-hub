#!/usr/bin/env bash
# PreToolUse hook (Bash): enforce AI-authorship conventions on commits and PRs.
# - Blocks `git commit`, `gh pr create`, `gh pr edit` whose command text carries
#   tool attribution (Co-Authored-By an AI, "Generated with ...").
# - Blocks `gh pr create` without `--label authorship:ai-assisted`.
# Body files passed with -F/--body-file/--file are checked too.
# Exit 2 = block; stderr is fed back to the model.
set -u

input=$(cat)
cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // empty' 2>/dev/null)
[ -z "$cmd" ] && exit 0

is_commit=0; is_pr_create=0; is_pr_edit=0
printf '%s' "$cmd" | grep -Eq '(^|[;&|[:space:]])git([[:space:]]+-C[[:space:]]+[^[:space:]]+)?[[:space:]]+commit([[:space:]]|$)' && is_commit=1
printf '%s' "$cmd" | grep -Eq '(^|[;&|[:space:]])gh[[:space:]]+pr[[:space:]]+create([[:space:]]|$)' && is_pr_create=1
printf '%s' "$cmd" | grep -Eq '(^|[;&|[:space:]])gh[[:space:]]+pr[[:space:]]+edit([[:space:]]|$)' && is_pr_edit=1
[ $((is_commit + is_pr_create + is_pr_edit)) -eq 0 ] && exit 0
printf '%s' "$cmd" | grep -Eq '(^|[[:space:]])(-h|--help)([[:space:]]|$)' && exit 0

# Text to scan: the command plus any body/message files it references.
text="$cmd"
for f in $(printf '%s' "$cmd" | grep -Eo '(-F|--file|--body-file)[= ]+[^ ;&|]+' | sed -E 's/^(-F|--file|--body-file)[= ]+//' | tr -d "\"'"); do
  f="${f/#\~/$HOME}"
  [ -f "$f" ] && text="$text
$(cat "$f")"
done

attr='Co-Authored-By:[^\n]*(Claude|anthropic|noreply@anthropic\.com|Copilot|Codex|OpenAI|Cursor)|Generated with \[?Claude|claude\.com/claude-code|🤖 Generated'
if printf '%s' "$text" | grep -Eiq "$attr"; then
  echo "Blocked: remove AI tool attribution (Co-Authored-By AI trailer / 'Generated with Claude Code') from the commit message or PR body. AI involvement is recorded with the 'authorship:ai-assisted' PR label instead." >&2
  exit 2
fi

if [ $is_pr_create -eq 1 ] \
  && ! printf '%s' "$cmd" | grep -Eq -- '--label[= ]+["'"'"']?[^ ]*authorship:ai-assisted' \
  && ! printf '%s' "$cmd" | grep -q 'AUTHORSHIP_LABEL_MISSING=1'; then
  echo "Blocked: add --label authorship:ai-assisted to gh pr create. Check it exists first: gh label list --search authorship:ai-assisted --json name. If it does not exist, do not create it: tell the user, and only with their OK retry with AUTHORSHIP_LABEL_MISSING=1 prefixed to the command." >&2
  exit 2
fi
exit 0
