---
name: prepare-pr
description: Final gate before opening a PR: size, tests, checks, title and description. Use for "prepare/open this PR".
---

# Prepare a Pull Request for Review

Stop at the first failing gate:

1. **Scope:** all changes committed and matching `.ai/<task-slug>/` plan and acceptance criteria.
2. **Size:** over 400 changed lines → stop, use `split-pr`.
3. **Tests:** full suite + type check pass.
4. **Quality:** `check-code-quality` (plus `check-java-quality` for Java).
5. **Infra:** dependent infra PRs exist or are merged; list them under Related PRs.

Then present a conventional title (`type: description`, <72 chars) and the description below for approval, and mark "ready for review" in `progress.md`.

```markdown
## Motivation
<Problem addressed. No implementation detail.>
## Changes
- <what changed>
## Test Coverage
## Observability
<logged/alerted on, or "none needed">
## Results
<what is now true>
## Risks
## Related PRs
<infra/env-repo PRs, or "none">
```
