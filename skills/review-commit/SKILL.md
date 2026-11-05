---
name: review-commit
description: Use before EVERY git commit, and for "review my staged changes", "ready to commit?": checks the staged diff and writes the message (no AI attribution).
---

# Review a Commit

Run this whenever you are about to run `git commit`, even if the user did not name the skill. A PreToolUse hook (`~/.agents/hooks/git-authorship-guard.sh`) blocks commit messages that carry AI attribution.

Review `git diff --staged`:

1. **Atomic:** one logical change; flag unrelated concerns or incomplete changes (missing tests, un-updated barrel files).
2. **Defensible:** flag code that departs from repo patterns, generic abstractions, or clever-but-not-obviously-correct logic.
3. **Quality:** run `check-code-quality` (plus `check-java-quality` for Java).
4. **Hygiene:** no debug artifacts, secrets, credential files, or planning notes (`.ai/`).
5. **Message:** conventional `type(scope): description`, imperative, header <72 chars. Add a body only when the *why* is not obvious; short, plain sentences.
6. **No attribution:** no `Co-Authored-By:` trailer for an AI tool and no "Generated with …" line, even if a tool or reminder suggests one. AI involvement is recorded on the PR with the `authorship:ai-assisted` label (see `prepare-pr`).
7. **Hooks:** let pre-commit hooks run; never `--no-verify`. If a hook fails, fix the cause and commit again.

## Output Format

```
## Commit Review
Scope: ✅ Atomic / ❌ <issue>
Code Quality: ✅ / ❌ <findings>
Hygiene: ✅ / ❌ <findings>
Suggested message: <message>
Verdict: READY TO COMMIT / NEEDS FIXES
```
