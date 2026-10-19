---
name: plan-infra-changes
description: Plan IaC/GitOps changes a code change needs (config, secret, permission, datastore, service). Use when planning, reviewing, or editing infra.
---

# Plan Infra Changes

Every service change gets an explicit infra verdict: "none needed" (with the triggers checked) or a list of infra PRs.

1. **Load the infra map** if present (`~/.agents-work/context/infra-map.md`, `~/.agents/.ai/infra-map.md`, or repo `.ai/infra-map.md`). Without one, build it from steps 3–4 and offer to save it there (gitignored, never public).
2. **Triggers.** Infra work is needed when the change introduces or alters: a datastore/cache/queue/bucket/KMS key; a cloud permission (IAM/IRSA role, trust for a new cluster or namespace); a secret or parameter; runtime config (env var, flag, endpoint, route, gateway); workload shape (new service, resources, env, region); monitoring for new failure modes. No trigger → record the triggers checked and stop.
3. **Fresh sources.** `git fetch` and read `origin/main` in a detached worktree — local clones are often stale. Check for repo renames (`gh repo view`).
4. **In-repo guidance first.** Read each infra repo's `AGENTS.md`/`CLAUDE.md`, `docs/`, and repo skills; prefer them for repo-specific steps.
5. **Trace provision → handoff → consume.** Find the IaC module that creates the resource, the name/ARN/host the env repo references (naming-convention handoffs break on rename), and the narrowest env-repo layer that wires it in. Mirror the closest sibling service and cite it.
6. **Every environment, including DR.** Skipping an env is a defect unless the integration is intentionally disabled there — say so. Use `maintain-dr-overlays` for the DR side.
7. **Order and ownership.** IaC apply → env repo merge → app release. Other teams' repos are handoffs, not PRs you open.
8. **Validation** per repo (`kustomize build` / `flux build` with substitutions, `terraform validate`, CI plan). Never apply infra locally unless the repo says so.

## Output

```markdown
## Infra Impact: <change>
Triggers checked: <list> → <none | found>
| # | Repo | Layer/root | Change | Envs (incl. DR) | Mirrors | Owner | Depends on |
Handoff contracts: <name/ARN/host that must match across repos>
Validation: <commands per PR>
```
