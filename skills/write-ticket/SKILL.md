---
name: write-ticket
description: Write a well-scoped engineering ticket (problem, success criteria, scope, infra impact). Use for "write a ticket", "turn this into a ticket".
---

# Write an Engineering Ticket

An implementer must be able to start without a meeting, and the work must fit in 12 coding hours (split it otherwise). Every success criterion is binary and verifiable. Note infra impact (incl. DR) and overlap with other work. Confirm with the user, then persist to `.ai/<task-slug>/ticket.md`.

## Output Format

```markdown
# Ticket: <short imperative title>

## Problem
## Proposed Solution
## Success Criteria
- [ ] <outcome>
- [ ] Tests written/passing
## Infra
<none | infra/env-repo changes, all envs incl. DR>
## Out of Scope
## Size Estimate
S / M / L — <N> hours
## Risks
```
