---
name: determine-patterns
description: Discover coding and testing patterns from live repo code before planning or implementing in an unfamiliar area.
---

# Determine Patterns from Live Code

Gather only the conventions the task needs, from real code in this repo — never carried over from another repo.

1. **Read repo guidance** (`AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, linter config), then check it against live code. When they conflict, flag it and follow the code.
2. **Search by behavior, not name.** Describe what the new code *does* ("tests an HTTP endpoint end-to-end") and find the closest existing code doing that job anywhere — including other source sets (`src/integration-test`, `e2e/`). Prefer recent files near the change.
3. **Copy cross-layer wiring.** When adding a peer of an existing flow (new endpoint beside an old one, REST beside GraphQL), trace how existing peers call through shared entry points and copy that chain.
4. **Sweep for helpers before writing shared code.** Grep task verbs (`format*`, `parse*`, `to*`, `build*`) and entity nouns; extend a partial helper rather than adding a parallel one.
5. **Prove absence.** "No existing example" lists the searches run. A new test style, layering, or file placement is a user decision.

Per-category checklists: `references/categories.md`.

## Output

```markdown
# Patterns: <repo> — <task>
- **<Rule>**: <imperative> — `path/to/exemplar.ts:10-25`
## Conflicts with guidance
## Absences (verified) — <searches> → <proposal, pending user decision>
```
