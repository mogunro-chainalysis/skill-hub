---
name: determine-patterns
description: Discover coding and testing patterns from live repo code before planning or implementing in an unfamiliar area.
---

# Determine Patterns from Live Code

Gather local coding and testing conventions from real code in the target repo — never carry over another repo's style or folder structure. When a similar feature, migration, or org-wide change already exists in a sibling repo, inspect it as a **precedent** and adapt it to the target repo's conventions.

1. **Read repo guidance** (`AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, linter config), then check it against live code. When they conflict, flag it and follow the code.
2. **Search by behavior, not name.** Describe what the new code *does* ("tests an HTTP endpoint end-to-end") and find the closest existing code doing that job anywhere — including other source sets (`src/integration-test`, `e2e/`). Prefer recent files near the change.
3. **Check sibling repo precedents (when applicable).** For cross-team migrations, shared tooling, or repeated org patterns, inspect merged PRs or `origin/main` in sibling repos to learn pitfalls, edge cases, and contracts — then translate to the target repo's local conventions.
4. **Copy cross-layer wiring.** When adding a peer of an existing flow (new endpoint beside an old one, REST beside GraphQL), trace how existing peers call through shared entry points and copy that chain.
5. **Sweep for helpers before writing shared code.** Grep task verbs (`format*`, `parse*`, `to*`, `build*`) and entity nouns; extend a partial helper rather than adding a parallel one.
6. **Prove absence.** "No existing example" lists the searches run. A new test style, layering, or file placement is a user decision.

Per-category checklists: `references/categories.md`.

## Output

```markdown
# Patterns: <repo> — <task>
- **<Rule>**: <imperative> — `path/to/exemplar.ts:10-25`
## Conflicts with guidance
## Absences (verified) — <searches> → <proposal, pending user decision>
```
