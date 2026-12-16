---
name: update-frontend-dependencies
description: Update frontend dependencies incrementally and safely. Use for "update deps", "bump packages", Renovate/Dependabot backlogs.
---

# Update Frontend Dependencies

## Procedure

1. **Analysis**: Identify package manager via lockfiles. Run audit/list to identify stale packages.
2. **Planning**: Create incremental update batches. Plan intermediate steps for 3+ major versions.
3. **Execution**: Use specified Node version. Update in logical batches (Core → Build → Deps → DevDeps). Run tests/lint/build after each batch.
4. **Safety**: Consult changelogs. Never use `--force`. Never use `--legacy-peer-deps`. Never edit lockfiles by hand.
5. **Tracking**: Maintain progress at `.ai/dependency-update/update-progress.md`.

## Rebasing Dependency & Renovate PRs

When updating or rebasing a stale Renovate/Dependabot PR onto `main`:
1. Checkout and rebase: `git fetch origin main && git rebase origin/main`.
2. Lockfile conflicts: never hand-edit lockfile merge markers. Accept `package.json` resolutions, re-run the repo's package manager install (`pnpm install`, `npm install`, or `yarn install`) to regenerate a clean lockfile, and `git add <lockfile>`.
3. Verify: run build, test, and lint commands.
4. Push: `git push --force-with-lease origin <branch>`.
