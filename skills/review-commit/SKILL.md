---
name: review-commit
description: Review staged changes and write a commit message. Use for "review my staged changes", "ready to commit?".
---

# Review a Commit

Review `git diff --staged`:

1. **Atomic:** one logical change; flag unrelated concerns or incomplete changes (missing tests, un-updated barrel files).
2. **Defensible:** flag code that departs from repo patterns, generic abstractions, or clever-but-not-obviously-correct logic.
3. **Quality:** run `check-code-quality` (plus `check-java-quality` for Java).
4. **Hygiene:** no debug artifacts, secrets, or credential files.
5. **Message:** conventional `type(scope): description`, imperative, <72 chars.

## Output Format

```
## Commit Review
Scope: ✅ Atomic / ❌ <issue>
Code Quality: ✅ / ❌ <findings>
Hygiene: ✅ / ❌ <findings>
Suggested message: <message>
Verdict: READY TO COMMIT / NEEDS FIXES
```
