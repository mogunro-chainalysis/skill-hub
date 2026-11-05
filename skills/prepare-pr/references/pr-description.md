# PR description: template, style, example

## 1. Find the repo's template first

Check in this order and use the first hit. If several templates exist (a `PULL_REQUEST_TEMPLATE/` directory), ask which one.

```sh
ls .github/pull_request_template.md .github/PULL_REQUEST_TEMPLATE.md \
   .github/PULL_REQUEST_TEMPLATE/ pull_request_template.md PULL_REQUEST_TEMPLATE.md \
   docs/pull_request_template.md docs/PULL_REQUEST_TEMPLATE.md 2>/dev/null
```

Case varies; also try `find . -maxdepth 3 -iname 'pull_request_template*' -not -path './node_modules/*'`.

- Keep the template's headings and their order. Fill each with content, then delete its HTML comments.
- Template comments are hints, not orders: never turn Results into a check log or Changes into a file list because a comment says "describe all changes".
- Omit an optional section (Risks, Related PRs) when there is nothing material to say. Never write "None" filler or "no risk".
- No template: use the fallback below.

## 2. Style

- Short, plain, factual. Simple sentences. One idea per sentence. Present tense.
- Name exact things: file, workflow, job, version, flag, PR number. Use backticks for identifiers.
- Motivation: the problem and why it matters now. No implementation.
- Changes: the main change first, then supporting details as bullets. Group by purpose, not by file. Say *why* only when a reviewer would ask.
- Results: what is now true, and what the reviewer or operator must do next (numbered if ordered). Separate "verified" from "expected". Not a list of passing commands.
- Risks: only concrete ones (affected system, consequence, mitigation).
- Describe the final diff, not the history of attempts.
- Before publishing, delete every sentence whose removal hides nothing important.
- No tool or AI attribution lines anywhere in the body. AI involvement is shown by the `authorship:ai-assisted` label only.

## 3. Fallback template

```markdown
**Motivation**

<problem, 1-3 sentences>

**Modification**

<main change in one sentence>

- <supporting detail>

**Result**

<what is now true; numbered steps if the reviewer must act>
```

Add `**Risks**`, `**Resolves**` (known ticket only, never invented) or `**Related PRs**` only when they have content.

## 4. Example of the target tone (illustrative)

```markdown
**Motivation**

The package registry moved. `service-api` 1.4.0 is needed by `consumer-service`, but its release tag still points at the old registry, so the regular CI cannot rebuild it.

**Modification**

`ci.yml` calls the shared `library-ci` workflow (pinned by SHA) instead of `legacy-ci`. A matrix builds `v1.4.0` with `checkout_ref` and `redirect_registry`:

- The tag is built on a local `main` branch, as the original release was.
- Old registry URLs resolve through the new registry. Versions already published are skipped.
- `gradle_tasks` is `:service-api:build`. Only `service-api` publishes a jar at that tag.
- Publish is on. Release stays off.

**Result**

This draft PR exists only to run CI. Do not merge it.

1. The `REGISTRY_TOKEN` secret exists.
2. Every internal dependency of `service-api` 1.4.0 is now on the new registry.
3. Watch the run until `service-api:1.4.0` is published. Then close this PR.
```
