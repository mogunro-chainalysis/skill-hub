---
name: plan-pr
description: File-level implementation plan for one PR. Use for "plan PR N", "how should I implement this", before coding.
---

# Plan a Pull Request

Read `.ai/<task-slug>/` (ticket-plan, decisions, progress) if present. Trace the live code the PR touches (and any sibling precedents via `determine-patterns`), fill in the template below, then **critique and revalidate** the plan before writing code. Persist the plan to `.ai/<task-slug>/pr-<N>-plan.md` when working on multi-step or multi-session tasks.

- Every **Create** cites the existing file it mirrors (`file:line`). No exemplar = a new convention → flag it as a decision for the user, with the searches that found nothing.
- Evaluate **security** (least privilege, auth/input boundaries, secret handling), **maintainability & YAGNI** (smallest sufficient change, no speculative abstractions), **performance** (hot paths, N+1/batching, payload/query cost), and **trade-offs** (why this approach over simpler alternatives).
- Record an infra verdict: "none (triggers checked)" or the infra PRs this depends on (`plan-infra-changes`, incl. DR).
- Over the PR size limit (400 changed lines) or ~8 coding hours → split (`split-pr` / `decompose-ticket`).
- **Critique & revalidate before coding:** grep-confirm every cited file, symbol, config key, and permission exists on `origin/main`; look for missed edge cases, wrong assumptions, over-engineering, and missing environments. Fix plan flaws before touching code. Present open decisions to the user before coding.

## Output Format

```markdown
# PR Plan: <branch-name>

## Scope / Not in Scope
## Design Review
- **Security:** <least privilege, auth, secrets, validation — or "no new surface">
- **Maintainability & YAGNI:** <why this is the smallest clean design>
- **Performance:** <hot-path, query, or payload impact — or "negligible">
- **Trade-offs:** <chosen approach vs. rejected alternative>
## Infra Impact
<none (triggers checked) | infra PRs + merge order>
## Test Strategy
- <behavior> — <level> (mirrors `path/to/existing.test.ts:NN`)
- Excluded: <bloat explicitly not written>
## Observability
<new logging/alerting — or "none">
## File Changes
### Step 1: <logical group>
- **Create** `path` — <purpose> (mirrors `path/to/exemplar.ts:NN`)
- **Modify** `path` — <what changes>
## Plan Critique (verified against live code)
- <assumption/edge case checked and resolved>
## Risks & Unknowns
## Size Estimate
~<N> lines | S/M/L | ~<N> coding hours
```
