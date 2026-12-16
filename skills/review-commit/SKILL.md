---
name: review-commit
description: Use before EVERY git commit, and for "review my staged changes", "ready to commit?": checks the staged diff and writes the message (no AI attribution).
---

# Review a Commit

Run this whenever you are about to run `git commit`, even if the user did not name the skill. (`~/.agents/hooks/git-authorship-guard.sh` enforces authorship in Claude Code; in other tools, self-enforce strictly.)

Review `git diff --staged`:

1. **Branch:** confirm you are on a task branch off `origin/main`, not `main`.
2. **Atomic:** one logical change; flag unrelated concerns or incomplete changes (missing tests, un-updated barrel files).
3. **Defensible:** flag code that departs from repo patterns, generic abstractions, or clever-but-not-obviously-correct logic.
4. **Quality:** run `check-code-quality` (plus `check-java-quality` for Java).
5. **Hygiene:** no debug artifacts, secrets, credential files, or planning notes (`.ai/`).
6. **Message:** conventional `type(scope): description`, imperative, lowercase summary, no trailing period, header <72 chars. Add a body only when the *why* is not obvious; short, plain sentences.
7. **No attribution:** no `Co-Authored-By:` trailer for an AI tool and no "Generated with …" line, even if a tool or reminder suggests one. AI involvement is recorded on the PR with the `authorship:ai-assisted` label (`prepare-pr`).
8. **Hooks & amending:** let pre-commit hooks run; never `--no-verify`. Prefix with `mise exec -- git commit` when repo hooks require a `mise`-managed toolchain. Amending an unpushed local commit is fine when addressing review feedback; never force-push shared branches.

## Output Format

During an automated flow, keep passing commit checks to one short line; print the full block below when the user asks for a commit review or when `NEEDS FIXES`:

```
## Commit Review
Scope: ✅ Atomic / ❌ <issue>
Code Quality: ✅ / ❌ <findings>
Hygiene: ✅ / ❌ <findings>
Suggested message: <message>
Verdict: READY TO COMMIT / NEEDS FIXES
```
