---
name: trace-cross-repo-bug
description: "Investigate a bug whose symptom and cause are in different repos (frontend/backend, library/consumer, app/infra). Use when a bug spans repos."
---

# Trace a Cross-Repo Bug

Cross-repo investigation drifts and exhausts context. Invoke this as soon as the next file you need is in another repo.

1. **Rule out a same-repo sibling** that already handles the analogous case — that's often the whole fix.
2. **Confirm scope** with the user before expanding into other repos.
3. **Keep a trace file** at `.ai/cross-repo-trace.md` in the primary repo (`references/template.md`); append every finding. It survives compaction and session restarts.
4. **Never `cd`.** Use `git -C /abs/path …` and absolute paths for every read; `cd` drift causes wrong-repo commands.
5. **Map before reading lines:** where the data is produced, transformed, consumed, and contracted (shared type, OpenAPI).
6. **Compare domain terms across repos.** The same word often means subtly different things on each side — a classic root cause.
7. **Confirm fix scope** (which repos, what order), then hand off to `plan-pr` or `decompose-ticket`.
