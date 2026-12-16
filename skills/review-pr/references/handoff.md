# Independent Review Handoff Prompt

When finishing implementation on non-trivial work (before opening PRs), print this ready-to-paste prompt for a fresh session. Supply **only** factual pointers (ticket URL, repo/worktree paths, branch names, base ref) — omit your rationale or self-assessment so the reviewer verifies from first principles.

```markdown
Use `review-pr` to perform an independent, adversarial, end-to-end review of the implementation for <TICKET-KEY> (<TICKET-URL>).

Targets to review (fetch `origin/main` first; diff against `origin/main`):
- `<repo-or-worktree-path>` — branch `<branch-name>` (HEAD `<short-sha>`)
<!-- Repeat for each repo/PR in the stack -->

Rules:
- Assume nothing from the diffs or commit messages.
- Read the ticket and any linked precedent tickets/PRs directly via MCPs and git.
- Verify every contract, identifier, permission/least-privilege scope, config key, and env/DR impact against live upstream/downstream repos.
- Evaluate security, maintainability, YAGNI, performance, and test coverage; run the repo's relevant tests yourself.
- Return a clear verdict (`APPROVE` or `REQUEST CHANGES`) with `file:line` citations for every Must Fix / Should Fix item.
```
