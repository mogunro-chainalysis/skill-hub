---
name: plan-pr
description: File-level implementation plan for one PR. Use for "plan PR N", "how should I implement this", before coding.
---

# Plan a Pull Request

Read `.ai/<task-slug>/` (ticket-plan, decisions, progress) if present. Trace the code the PR touches, then fill in the template below. Persist the approved plan to `.ai/<task-slug>/pr-<N>-plan.md`.

- Every **Create** cites the existing file it mirrors (`file:line`). No exemplar = a new convention → flag it as a decision for the user, with the searches that found nothing.
- Record an infra verdict: "none (triggers checked)" or the infra PRs this depends on (`plan-infra-changes`).
- Over the PR size limit or ~8 coding hours → recommend `split-pr`.
- Present for approval before writing code.

## Output Format

```markdown
# PR Plan: <branch-name>

## Scope / Not in Scope
## Infra Impact
<none (triggers checked) | infra PRs + order>
## Test Strategy
- <behavior> — <level> (mirrors `path/to/existing.test.ts:NN`)
- Excluded: <bloat explicitly not written>
## Observability
<new logging/alerting — or "none">
## File Changes
### Step 1: <logical group>
- **Create** `path` — <purpose> (mirrors `path/to/exemplar.ts:NN`)
- **Modify** `path` — <what changes>
## Risks & Unknowns
## Size Estimate
~<N> lines | S/M/L | ~<N> coding hours
```
