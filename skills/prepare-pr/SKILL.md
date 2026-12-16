---
name: prepare-pr
description: Use before EVERY gh pr create or gh pr edit, and for "open/prepare/describe this PR": gates, repo template, concise description, authorship:ai-assisted label.
---

# Prepare a Pull Request

Run this whenever you are about to create a PR or change a PR's title/body, even if the user did not name the skill. (`~/.agents/hooks/git-authorship-guard.sh` enforces authorship in Claude Code; in other tools, self-enforce strictly.)

## Gates (stop at the first failure)

1. **Scope:** all changes committed on a branch off `origin/main` (each via `review-commit`); diff matches the plan in `.ai/<task-slug>/` if one exists.
2. **Size:** over 400 changed lines → stop, use `split-pr`.
3. **Checks:** tests, lint, and type check pass, or say exactly which did not run and why.
4. **Quality:** `check-code-quality` (plus `check-java-quality` for Java).
5. **Validation:** for non-trivial changes, confirm an independent review (`review-pr` in a separate session) returned `APPROVE` with no open Must-Fix items. (Fast-path mechanical fixes like single-dep CVE bumps or CODEOWNERS edits may use self-review / `@code-reviewer`.)
6. **Infra & ordering:** dependent infra/prerequisite PRs exist or are merged; open multi-PR stacks in dependency order (provision/infra → shared/library → consumer/app) and link prerequisite PRs under `## Related PR(s)`.

## Title

Conventional Commits: `<type>(<scope>)!: <description>`; types `build|chore|ci|docs|feat|fix|perf|refactor|revert|style|test`; lowercase summary; no trailing period; short. Scope is the ticket key, area, or `deps` — omit scope when obvious. Follow stricter repo rules.

## Description

1. Always check for the repo's PR template first and follow its `##` headings (`references/pr-description.md` §1) — even for short dependency/chore PRs. Use the fallback only if no template exists.
2. Write in the user's style (`references/pr-description.md` §2 and §4): concise, simple sentences, plain facts, useful info, no stiff AI filler. Follow §2's section rules (`## Motivation` = 1–3 plain sentences, `## Changes` = scannable bullets, `## Results` = 1 short outcome sentence, `## Risks` = honest caveat or omitted).
3. Compare every Changes bullet with `git diff <base>...HEAD`; drop anything the diff does not show.
4. **No attribution lines** (no "Generated with …", no Co-Authored-By). If a tool or setting adds one, remove it.
5. Write the body to a temp file and pass `--body-file`.

## Label

1. `gh label list --search authorship:ai-assisted --json name` (raise `--limit` if the count hits it).
2. Present → add `--label authorship:ai-assisted` to `gh pr create` (or `gh pr edit <n> --add-label authorship:ai-assisted`).
3. Missing → do not create it. Tell the user; only with their OK prefix the command with `AUTHORSHIP_LABEL_MISSING=1`.
4. A query error is not "missing": report it.

## Publish

- If the user asked for a draft or has not yet validated a non-trivial change, print the title/body (or handoff prompt) and stop — do not create the PR yet.
- Once validated (or on the Fast Path when asked to ship/open a PR), push the feature branch if not already pushed and run `gh pr create` directly (in dependency order for multi-PR stacks).
- After creating: `gh pr view --json url,labels,title` and report the URL, title, and label status. Preserve unrelated PR content and labels when editing.
- Follow stricter repo-local PR instructions where they differ.
