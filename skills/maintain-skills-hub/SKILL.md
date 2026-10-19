---
name: maintain-skills-hub
description: Audit, update, and maintain the global skills hub (~/.agents). Use for "audit my skills", "clean up the hub", after adding skills.
---

# Maintain the Global Agent Skills Hub

Keep `~/.agents/` healthy, current, and compact. The hub remote is **public**.

## Procedure

1. **Inventory** skills, agents (`claude/`, `opencode/`, `codex/`), commands, and instructions.
2. **Measure usage and cost before judging.** OpenCode is the primary tool: query `~/.local/share/opencode/opencode.db` read-only (`session` cost/tokens/`parent_id`; `part.data` with `tool='skill'`, `state.input.name`). Cross-check spend against the latest LiteLLM export in `~/.agents/.ai/usage/` — OpenCode's cost field reads low and misses other clients. Claude/Codex transcripts are secondary.
3. **Symlinks**: run `bash ~/.agents/setup.sh` and report any WARN lines or broken links.
4. **Audit** each artifact with `write-a-skill` (Audit section). Keep knowledge the model can't infer and guardrails; cut procedure a capable model already follows. Global rules never mandate a skill chain. Smoke-test agents: `opencode run --agent <name> "say ok"`.
5. **Scrub**: `grep -rniE` for company names, internal hosts, account IDs, ticket prefixes, personal stories, and model names. Move team-specific content to gitignored `.ai/` or the owning repo. Confirm no usage exports or other untracked data files sit in the hub.
6. **De-duplicate and condense**: one home per rule. Global rules live in `instructions/AGENTS.md`; skills point to them. Keep descriptions ≤ ~150 chars.
7. **Cross-references**: after any rename or merge, grep for the old names and old rule numbers.
8. **Log** to `references/CHANGELOG.md` (gitignored).
