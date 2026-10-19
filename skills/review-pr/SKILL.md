---
name: review-pr
description: Thorough review of a PR or branch diff against its ticket. Use for "review this PR", "code review before merge", pre-merge gating.
---

# Review a Pull Request

Verify every claim against the actual code. When in doubt, request changes.

1. **Get the ticket.** If the user didn't provide one, ask for it (or a link) first — without the intended behaviour you can only catch mechanics. No ticket → proceed and say so in the output.
2. **Diff:** `git diff $(git merge-base origin/HEAD HEAD)...HEAD`. Read surrounding files and the source of truth (upstream repo, spec, docs), not just the PR description. Treat "verified by testing" claims as claims until they trace to evidence.
3. **Size:** over the PR size limit (400) → ❌ blocker, recommend `split-pr`.
4. **Requirements:** every acceptance criterion met? Anything present that's outside the ticket?
5. **Correctness:** grep the whole codebase to confirm identifiers, config keys, and paths match character-for-character.
6. **Patterns:** each new file vs the existing code doing the same job, including how sibling layers call each other and which test suite covers this behavior type. An unjustified new convention is a finding.
7. **Proportionality:** if a narrower same-repo fix (copying a working sibling) looks possible, flag an oversized solution (new published API, cross-repo, infra/DB).
8. **Infra:** new config, secret, permission, datastore, or service without matching infra changes in all envs incl. DR → finding.
9. **Tests:** missing tests on new behaviour → ❌ request changes. Judge against `write-tests`. User-visible fixes need evidence of a fresh live check.
10. **Quality:** run `check-code-quality`, plus `check-java-quality` for Java.
11. **Verify fix suggestions.** Grep-confirm that symbols and signatures exist before recommending. Label unverified fixes **🟠 Speculative**.

## Output

Use `references/output.md`.
