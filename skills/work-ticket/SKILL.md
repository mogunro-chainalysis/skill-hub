---
name: work-ticket
description: End-to-end delivery: research, validate, patterns, plan & critique, branch, commit, cross-session review, ordered PRs. Use for "work on this ticket".
---

# Work a Ticket End-to-End

Orchestrate the full delivery loop from research to validated PRs. Point to specialized skills for each phase rather than improvising.

## Fast Path (trivial / mechanical tasks)

Use this only for single-concern mechanical changes (single dependency/CVE bump, CODEOWNERS edit, typo, config value tweak) with no architectural or cross-service trade-offs:
1. Verify live repo state on fresh `origin/main` (check sibling examples if applicable).
2. Create a branch off `origin/main`, apply the fix, run checks.
3. Commit (`review-commit`), push the feature branch, and open the PR (`prepare-pr`).

## Full Flow (default)

1. **Research.** Read the ticket, linked docs, discussions, and alerts via available MCPs; fetch and inspect the target repo(s) and upstream/downstream callers directly.
2. **Validate & re-check findings.** Re-verify every key assumption against live code, git history, config, and official docs. Never trust a single search, stale doc, or relayed summary — resolve gaps and contradictions before planning.
3. **Discover patterns & precedents.** Run `determine-patterns` on the target repo for local conventions, and search sibling repos for prior examples of similar migrations or features to adapt.
4. **Design & plan.** Run `plan-pr` (and `plan-infra-changes` for every env incl. DR; `tech-design` if comparing non-trivial architectures). Explicitly evaluate **security**, **maintainability**, **performance**, **trade-offs**, and **YAGNI**.
5. **Critique & revalidate the plan.** Adversarially stress-test the plan before writing code:
   - Grep-confirm every cited file, symbol, config key, and permission exists on `origin/main`.
   - Challenge scope and complexity: can a narrower same-repo sibling pattern solve this?
   - Check security/least privilege, edge cases, failure modes, and missing environments (incl. DR).
   - Revise the plan if any gap surfaces; surface genuine product/scope decisions to the user before coding.
6. **Split & order PRs.** If changes exceed 400 lines or span repos/infra, run `decompose-ticket` / `split-pr` and lock the creation/merge order (provision/infra → shared/library → consumer/app).
7. **Branch off fresh `origin/main`.** Fetch `origin` and create a clean branch or worktree per PR/repo (`feat/<ticket>-<slug>`, `fix/<slug>`, `chore/<slug>`). Never edit on `main`.
8. **Implement in clean commits.** Build the smallest complete slice with functional tests (`write-tests`). Run the repo's tests, lint, typecheck, and build; commit atomically via `review-commit`.
9. **Push & independent AI review.** Push the feature branch(es), then print a ready-to-paste zero-assumptions review prompt using `review-pr/references/handoff.md` so a separate session independently audits the diff against the ticket and live repos. Address findings, re-run checks, amend or add clean commits, and push again until the independent review returns `APPROVE`.
10. **Open PRs in dependency order.** Once validated (or immediately on the Fast Path), run `prepare-pr` for each PR in dependency order, linking prerequisite PR URLs under `## Related PR(s)`.
