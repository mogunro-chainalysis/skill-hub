#!/usr/bin/env bash
# Tests for git-authorship-guard.sh. Run: ~/.agents/hooks/test-git-authorship-guard.sh
H="$(dirname "$0")/git-authorship-guard.sh"
fail=0
t() { # $1 command, $2 expected exit, $3 label
  printf '%s' "$1" | jq -Rs '{tool_name:"Bash",tool_input:{command:.}}' | "$H" >/dev/null 2>&1
  got=$?
  if [ "$got" = "$2" ]; then echo "ok   $3"; else echo "FAIL $3 (got $got, want $2)"; fail=1; fi
}
DOMAIN="anthropic.com"
TRAILER="Co-Authored-By: Claude <noreply@${DOMAIN}>"
GEN="Generated with [Claude Code](https://claude.com/claude-code)"
body=$(mktemp)

t 'ls -la' 0 "non-git command"
t 'git log --grep commit' 0 "git log mentioning commit"
t 'git commit -m "fix: x"' 0 "clean commit"
t 'git -C ~/repos/x commit -m "chore: y"' 0 "git -C commit"
t "git commit -m \"fix: x

$TRAILER\"" 2 "commit with AI trailer"
t 'gh pr create --help' 0 "pr create --help"
t 'gh pr create --title "fix: a" --body x' 2 "pr create without label"
t 'gh pr create --title "fix: a" --body x --label authorship:ai-assisted' 0 "pr create with label"
t 'AUTHORSHIP_LABEL_MISSING=1 gh pr create --title "fix: a" --body x' 0 "pr create, label missing acknowledged"
t "gh pr create --label authorship:ai-assisted --body \"$GEN\"" 2 "pr body with generated-by line"
printf '## Motivation\nx\n\n%s\n' "$GEN" > "$body"
t "gh pr create --label authorship:ai-assisted --body-file $body" 2 "pr body-file with generated-by line"
t "gh pr edit 12 --body-file $body" 2 "pr edit body-file with attribution"
printf '## Motivation\nx\n' > "$body"
t "gh pr edit 12 --body-file $body" 0 "pr edit clean body-file"
t "git commit -F $body" 0 "commit -F clean file"
printf 'fix: x\n\n%s\n' "$TRAILER" > "$body"
t "git commit -F $body" 2 "commit -F file with trailer"

rm -f "$body"
exit $fail
