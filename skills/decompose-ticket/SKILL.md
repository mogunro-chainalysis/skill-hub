---
name: decompose-ticket
description: "Break a ticket into ordered, right-sized PRs across one or more repos (incl. infra). Use for 'break this down into PRs', 'plan this ticket'."
---

# Decompose a Ticket into Pull Requests

Explore the repos involved, then write `.ai/<task-slug>/ticket-plan.md` from `references/template.md` and a `progress.md` listing every PR as "not started". If a matching `.ai/` folder exists, ask whether to resume or start fresh.

Rules that models tend to miss:

- **Caps:** a ticket fits in 12 coding hours, a PR in 8 (S <2h · M 2–4h · L 4–8h). Larger → find the split point first. PR size limit per `split-pr`.
- **Infra PRs join the plan** (`plan-infra-changes`, incl. DR), ordered **provision/infra → shared/library → consumer/app → cleanup**.
- **Creation & merge order:** open PRs in dependency order and list prerequisite PR URLs under `## Related PR(s)` on each downstream PR.
- Tests and observability ship in each PR — never a trailing "cleanup" PR.
- A PR that changes a shared unit's runtime contract includes its consumer migrations unless a staged rollout is planned.
- Put any "this isn't scope creep" inclusion to the user as an explicit yes/no.
- For multi-repo tickets, write the dependency graph plus that repo's scope into each repo's `.ai/<task-slug>/`.

Present the plan and get confirmation before persisting.
