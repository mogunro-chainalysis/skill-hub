# PR description: template, style, examples

## 1. Find the repo's template first

Check in this order and use the first hit. If several templates exist (a `PULL_REQUEST_TEMPLATE/` directory), ask which one.

```sh
ls .github/pull_request_template.md .github/PULL_REQUEST_TEMPLATE.md \
   .github/PULL_REQUEST_TEMPLATE/ pull_request_template.md PULL_REQUEST_TEMPLATE.md \
   docs/pull_request_template.md docs/PULL_REQUEST_TEMPLATE.md 2>/dev/null
```

Case varies; also try `find . -maxdepth 3 -iname 'pull_request_template*' -not -path './node_modules/*'`.

- Keep the template's exact headings and their order (even for small fix/chore PRs). Fill each section cleanly, then delete its HTML comments.
- Template comments are hints, not orders: never turn Results into a test/command log.
- Delete optional sections (`## Risks`, `## Resolves`, `## Related PR(s)`) when there is nothing material to say. Never write "None" or "No risk" filler.
- No template: use the fallback in §3.

## 2. Style

- Short, plain, factual. Simple sentences. One idea per sentence. Write like a human teammate, not a formal report.
- Name exact things: file, migration, function, column, package, version, PR URL. Use backticks for identifiers.
- Keep the whole body concise. Cut filler phrases ("remain enforced across future updates", "ensures compatibility", "this PR addresses").
- **Motivation** — 1–3 plain sentences explaining the problem and why now (link a failing/blocking PR if helpful). No implementation details, no history of attempts.
- **Changes** — short scannable bullets of what changed, naming exact files/symbols/versions. Short nested sub-bullets are fine when one file or migration performs multiple discrete steps.
- **Results** — **one short, plain outcome sentence** stating what is now true once merged. Not a check log, not commands run.
- **Risks** — one honest, plain sentence when a real caveat, leftover code, or rollout watchpoint remains; omit the section otherwise.
- **Resolves / Related PR(s)** — bare clickable URLs (ticket URL, prerequisite or companion PR URLs); omit when none apply.
- Compare against `git diff <base>...HEAD` and delete every sentence whose removal hides nothing useful.
- No tool or AI attribution lines anywhere in the body. AI involvement is shown by the `authorship:ai-assisted` label only.

## 3. Fallback template (only when repo has no PR template)

```markdown
## Motivation

<1-3 plain sentences>

## Changes

- <exact change>

## Results

<1 short outcome sentence>
```

Add `## Risks`, `## Resolves` (known ticket URL only, never invented), or `## Related PR(s)` only when they have content.

## 4. Examples of the target tone

### Feature / migration PR (all sections used)

Title: `feat(PROJ-1076): disable legacy_request flow`

```markdown
## Motivation
We no longer support `LEGACY_REQUEST` in this service. The `messages` table and write path should be cleaned up before migrating to the new store, so no new messages contain `LEGACY_REQUEST`.

## Changes
- Add `V72__convert_legacy_request_messages.sql` that for every `LEGACY_REQUEST` row:
  - sets `type = 'COMMENT'`
  - merges `title` into `message`
  - copies the original `title` into a new `legacy_title` column, then nulls `title`
  - sets a new `legacy_request` boolean to `true`
- `saveMessageFromRequest` now always saves as `COMMENT` and performs the same title merge. No new row can create a legacy request.
- Fix a `MessageCountService` bug where watch counts used the request last-seen timestamp instead of the watch timestamp.

## Results
`LEGACY_REQUEST` code is functionally dead.

## Risks
`LEGACY_REQUEST` logic was left in the codebase, although it should be inaccessible.

## Resolves
https://example.atlassian.net/browse/PROJ-1076

## Related PR(s)
https://github.com/org/ui-repo/pull/284
https://github.com/org/host-app/pull/13099
```

### Dependency / small fix PR (empty optional sections omitted)

Title: `fix: update vite-plugin-dts 5.0.3`

```markdown
## Motivation
After upgrading to TypeScript 6, the UI package fails the host app's lint and type checks: https://github.com/org/host-app/pull/12672

TypeScript 6 is not compatible with older versions of `vite-plugin-dts`, which breaks generated types for consumer apps. `vite-plugin-dts` 5.0.3 supports TypeScript 6 and emits the types the host app expects.

## Changes
- update `vite-plugin-dts` to `5.0.3`
- update `vite.config.ts` for the new option names
- add `@microsoft/api-extractor` as a peer dependency of `vite-plugin-dts`

## Results
The UI package can be updated in the host app.
```

### Minimal PR (1-sentence Motivation, 1 bullet, 1-sentence Result)

Title: `feat(migrations): copy missing migrations to target-db`

```markdown
## Motivation
Migrations V69-V71 were added to `source-service` but were not added to `target-service`.

## Changes
- copy `V69__add_column.sql`, `V70__progress_table.sql`, and `V71__drop_unused.sql` to `target-db`

## Results
Migrations are now at parity with `source-service`.
```
