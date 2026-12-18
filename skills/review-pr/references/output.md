# Review Output Template

```markdown
## PR Review: <branch-name>

### Ticket: <id/link, or ⚠️ none provided>
### Size: ✅ <N> lines / ❌ <N> lines (must split)
### Scope: ✅ Focused / ❌ Multiple concerns

### Requirements Coverage
- <criterion met ✅ / missing ❌ / out-of-scope ⚠️>

### Correctness
- <finding or ✅>

### Architecture & Patterns
- <finding or ✅>

### Infra Impact
- <matching infra/env-repo changes for all envs incl. DR ✅ / missing ❌ / n/a>

### Test Coverage
- <finding or ✅>
- Suite: ✅ passing / ❌ failing

### Code Quality
- check-code-quality: ✅ / ❌
- check-java-quality: ✅ / ❌ / n/a

---

### Summary
- 🔴 Must Fix: <count>
- 🟡 Should Fix: <count>
- 🟠 Speculative: <count>

### Verdict: ✅ APPROVE / ❌ REQUEST CHANGES
```

## Pasteable GitHub Comment Format

1. Use this format when drafting GitHub feedback or when the user asks for a pasteable comment, raw Markdown, or visible Markdown symbols. For a regular review, use the report above.
2. Put the exact comment body inside one fenced `markdown` block so headings, links, tables, and backticks copy literally. Use a longer outer fence if the body contains fenced code. For separate inline comments, use one block per comment and label its target outside the block.
3. When reformatting an existing review, keep the selected findings, evidence, links, and caveats. Use a numbered heading per finding in a combined comment. Include a before/after table when it clarifies a verified behavior difference. Omit empty severity sections and a second rendered copy.

```markdown
AI Review:

### 1. <Concrete change requested>

[`File:lines`](<commit permalink>) <what the code does and when it matters>.

<Verified evidence and its limits.> **<Specific requested change.>**

### 2. <Test the affected behavior>

<What the existing test misses.> Given <input>, assert <observable outcome>.
```
