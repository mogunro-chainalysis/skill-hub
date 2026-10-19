---
name: tech-design
description: Write a design doc comparing approaches before coding. Use for "design doc", "which approach", non-trivial features.
---

# Write a Technical Design Document

Fill in the template below and persist it to `.ai/<task-slug>/tech-design.md`.

- Compare at least two approaches. If the leading one needs cross-repo, published-API, or infra/DB changes, state why a narrower same-repo option (e.g. mirroring a working sibling) was ruled out.
- Include infra impact for every environment, including DR (`plan-infra-changes`).
- Resolve open questions with `grill-me` when the user is available. A senior engineer reviews before implementation.

## Output Format

```markdown
# Technical Design: <title>

## Problem Statement
## Success Criteria
- [ ] <measurable outcome>
## Options Considered
| Option | Benefits | Drawbacks |
## Recommended Approach
<choice and rationale: simplicity, maintainability, performance>
## Impact Map
- **Modules changed** / **Consumers affected** / **Contract changes** / **Infra (incl. DR)**
## Test Strategy
## Observability & Performance Risks
## Open Questions
- [ ] <question>
```
