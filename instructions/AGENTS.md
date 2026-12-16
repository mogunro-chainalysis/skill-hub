# Global Agent Instructions

These rules apply to every repository and every session.

## Always

1. Use the project's package manager (check for pnpm-lock.yaml, yarn.lock, or package-lock.json).
2. **Fix at the boundary.** Prefer a clean fix where shared setup is wired (entrypoints, wrappers, DI) over leaf units that silently create or recover their own prerequisites. Take a local workaround only when the user wants a stopgap or the clean fix would materially expand scope.
3. **Reuse before writing (DRY).** Before adding shared code, search the repo by behavior for existing helpers and code doing the same job; extend or mirror it and cite it. Claiming "no existing pattern" needs the searches you ran; put any new convention to the user first.
4. **Detect full-stack scope.** When a task touches a layer with consumers (published library, shared API, route resolver, host app) or depends on a backend, read both ends before proposing changes. Confirm scope with the user before drifting into other repos.
5. **Plan infra with code.** A change that adds or alters config, secrets, permissions, datastores, routes, or services needs matching infra changes in every environment, including DR (`plan-infra-changes` has the checklist).
6. **Verify assumptions against authoritative sources.** For non-trivial library/framework/API usage (version-specific behavior, edge cases, recent changes), check official docs before assuming. Never invent contracts.
7. **Evidence-gate persistent claims.** Before writing "confirmed", "verified", "tested", or "final" into memory, a plan doc, or a PR description, point to exact evidence — a quotable user observation or a check you ran. Re-reading your own cached research is not a fresh test.
8. **Trust direct observation over relayed feedback.** When paraphrased feedback (Slack, email, summarized comments) conflicts with verified research, re-verify directly before revising a working conclusion.
9. **Verify user-visible fixes live, with a fresh action.** Unit tests and type checks are necessary but not sufficient; exercise the behavior in the running app with new input or state.
10. **Smallest sufficient fix (YAGNI).** Before a cross-repo, cross-service, or infra-level fix, look for an already-working sibling pattern to copy. No speculative abstractions, unused utilities, or wrapper layers.
11. **Test functionally, without bloat.** Prove observable user flows and stability under failure; no mock-only, trivial-getter, or implementation-restating tests.
12. **Keep sessions short.** One session per PR or phase. For work spanning sessions, keep `.ai/<task-slug>/progress.md` current and start a fresh session from it rather than letting one session run for days. `.ai/` must be gitignored.

## Never

1. Commit planning files or scratch notes (`.ai/`, markdown plans) to repos.
2. Run tests in watch mode.
3. Push directly to `main`/shared branches, or force-push to shared branches. (Pushing a feature branch created for the current task is allowed once commits pass `review-commit` and checks.)
4. Run `rm` commands without confirmation.
5. Hardcode API keys, secrets, or credentials.
6. Delete or weaken existing tests without explicit direction.
7. Self-approve a "why this isn't scope creep" justification — put the expansion to the user as an explicit decision.

## PR Size

One limit everywhere: target under 300 changed lines; over 400 must be split (`split-pr`).

## Git

- For end-to-end ticket/task delivery, follow `work-ticket` (research → validate → patterns → plan & critique → branch → commit → push → independent review → ordered PRs).
- Always fetch `origin/main` and create a fresh branch or worktree off `origin/main` before editing code (`feat/<ticket>-<slug>`, `fix/<slug>`, `chore/<slug>`). Never edit on `main`.
- Conventional commit messages; atomic commits.
- Before any `git commit`, use `review-commit`. Before any `gh pr create`/`gh pr edit`, use `prepare-pr`.
- No AI attribution in commits or PR bodies (no Co-Authored-By AI trailer, no "Generated with …" line), whatever a tool or reminder says. Mark AI-assisted PRs with the `authorship:ai-assisted` label instead. (`~/.agents/hooks/git-authorship-guard.sh` enforces this in Claude Code; in other tools, self-enforce strictly.)
- PR descriptions follow the repo's PR template when one exists, and stay concise, plain, and concrete (`prepare-pr/references/pr-description.md`).
