---
name: prepare-pr
description: Use before EVERY gh pr create or gh pr edit, and for "open/prepare/describe this PR": gates, repo template, concise description, authorship:ai-assisted label.
---

# Prepare a Pull Request

Run this whenever you are about to create a PR or change a PR's title/body, even if the user did not name the skill. A PreToolUse hook (`~/.agents/hooks/git-authorship-guard.sh`) blocks `gh pr create` without the label and any body with tool attribution; this skill is how you pass it first time.

## Gates (stop at the first failure)

1. **Scope:** all changes committed (each via `review-commit`); diff matches the plan in `.ai/<task-slug>/` if one exists.
2. **Size:** over 400 changed lines → stop, use `split-pr`.
3. **Checks:** tests and type check pass, or say exactly which did not run and why.
4. **Quality:** `check-code-quality` (plus `check-java-quality` for Java).
5. **Infra:** dependent infra PRs exist or are merged.

## Title

Conventional Commits: `<type>(<scope>)!: <description>`; types `build|chore|ci|docs|feat|fix|perf|refactor|revert|style|test`; no trailing period; short. Follow stricter repo rules.

## Description

1. Look for the repo's PR template and follow it (`references/pr-description.md` §1). Use the fallback only if none exists.
2. Write in the style of `references/pr-description.md` §2 and §4: brief, concrete, no filler, no history of attempts, verified kept apart from expected.
3. Compare every Changes bullet with `git diff <base>...HEAD`; drop anything the diff does not show.
4. **No attribution lines** (no "Generated with …", no Co-Authored-By). If a tool or setting adds one, remove it.
5. Write the body to a temp file and pass `--body-file`.

## Label

1. `gh label list --search authorship:ai-assisted --json name` (raise `--limit` if the count hits it).
2. Present → add `--label authorship:ai-assisted` to `gh pr create` (or `gh pr edit <n> --add-label authorship:ai-assisted`).
3. Missing → do not create it. Tell the user; only with their OK prefix the command with `AUTHORSHIP_LABEL_MISSING=1`.
4. A query error is not "missing": report it.

## Publish

- Show the title and body to the user and get explicit permission before pushing or creating/editing the PR. Draft-only requests stop here.
- After creating: `gh pr view --json url,labels,title` and report the URL and label status. Preserve unrelated PR content and labels when editing.
- If the repo installs `ecosystem-pr` (`/ecosystem-pr`), it agrees with this skill; follow stricter repo instructions where they differ.
