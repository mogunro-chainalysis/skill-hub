---
name: review-pr
description: Thorough review of a PR or branch diff against its ticket. Use for "review this PR", "code review before merge", pre-merge gating.
---

# Review a Pull Request

Verify every claim against live code. Assume nothing from commit messages, PR descriptions, or an author session's summary. When in doubt, recommend changes in the report.

## GitHub publication

1. Deliver the review in chat by default. A request to review a PR or report back authorizes read-only GitHub access. Keep drafts in chat, including inline comments; do not create a pending review on GitHub.
2. Before sending feedback to GitHub, show the exact text, target PR, inline locations (if any), and review action. Prefix each proposed GitHub comment and review summary with `AI Review:`. Wait for the user's explicit confirmation of that draft.
3. Post only the confirmed feedback. Use comments only unless the user explicitly confirms a formal **Approve** or **Request changes** action for that PR. A verdict in the report is a recommendation, not permission to submit it.

1. **Get the ticket.** If the user didn't provide one, ask for it (or a link) first — without the intended behaviour you can only catch mechanics. No ticket → proceed and say so in the output.
2. **Fresh diff & independent verification.** Fetch `origin` and inspect `git diff $(git merge-base origin/HEAD HEAD)...HEAD` (or across every repo/worktree in a cross-repo change). Read surrounding files, upstream/downstream callers, env/GitOps repos, and official docs directly — treat "verified by testing" claims as unverified until you run checks or trace them to concrete evidence.
3. **Size:** over the PR size limit (400) → ❌ blocker, recommend `split-pr`.
4. **Requirements:** every acceptance criterion met? Anything present that's outside the ticket?
5. **Correctness & security:** grep the codebase (and callees/config repos when relevant) to confirm identifiers, config keys, permissions/least privilege, and paths match character-for-character.
6. **Patterns:** each new file vs the existing code doing the same job, including how sibling layers call each other and which test suite covers this behavior type. An unjustified new convention is a finding.
7. **Proportionality & performance:** if a narrower same-repo fix (copying a working sibling) looks possible, flag an oversized solution (new published API, cross-repo, infra/DB). Flag obvious hot-path or query regressions.
8. **Infra:** new config, secret, permission, datastore, or service without matching infra changes in all envs incl. DR → finding.
9. **Tests:** missing tests on new behaviour → recommend changes. Run the relevant test suite yourself when possible. Judge against `write-tests`. User-visible fixes need evidence of a fresh live check.
10. **Quality:** run `check-code-quality`, plus `check-java-quality` for Java.
11. **Verify fix suggestions.** Grep-confirm that symbols and signatures exist before recommending. Label unverified fixes **🟠 Speculative**.

## Output & Handoff

- Use `references/output.md` (full diagnostic report with `✅ APPROVE` / `❌ REQUEST CHANGES`, or pasteable GitHub comment format when preparing comments for GitHub).
- When handing off an implementation branch for an independent review in a separate session, emit the prompt template in `references/handoff.md`.
