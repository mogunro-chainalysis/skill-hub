# Global Agent Skills Hub

A centralized system for sharing skills, agents, and instructions across all agentic
coding tools: **Claude Code**, **OpenCode**, **Codex CLI**, and **Goose**.

## Architecture

```
~/.agents/                          ← This directory (source of truth)
├── skills/                         ← Global SKILL.md skills (agentskills.io format)
│   ├── check-code-quality/
│   ├── plan-infra-changes/
│   └── ...
├── agents/                         ← Global agent definitions
│   ├── claude/                     ← Claude Code (.md, Claude frontmatter)
│   ├── opencode/                   ← OpenCode (.md, OpenCode frontmatter)
│   └── codex/                      ← Codex CLI (.toml format)
├── instructions/
│   ├── AGENTS.md                   ← Global rules (all tools)
├── hooks/                          ← Claude Code hook scripts (see Hooks)
├── setup.sh                        ← Creates all symlinks
├── vendor-skills.sh                ← Syncs pinned third-party skills into skills/
├── add-repo.sh                     ← Sets up a repo for cross-agent compatibility
└── README.md                       ← This file
```

## Hooks (Claude Code)

`hooks/git-authorship-guard.sh` is a `PreToolUse` hook on `Bash`, registered in
`~/.claude/settings.json`. It blocks `git commit` / `gh pr create` / `gh pr edit`
whose message or body file carries AI attribution, and `gh pr create` without
`--label authorship:ai-assisted` (unless prefixed `AUTHORSHIP_LABEL_MISSING=1`
after the user agrees). `--help` is ignored. `~/.claude/settings.json` also sets
`attribution` to empty strings so Claude Code adds none itself.

Test: `~/.agents/hooks/test-git-authorship-guard.sh`.

Registration (merge into `hooks.PreToolUse`; setup.sh does not do this):

```json
{ "matcher": "Bash", "hooks": [{ "type": "command",
  "command": "$HOME/.agents/hooks/git-authorship-guard.sh", "timeout": 10 }] }
```

## How Each Tool Discovers Skills

| Path                              | Claude Code | OpenCode | Codex CLI | Goose |
|-----------------------------------|:-----------:|:--------:|:---------:|:-----:|
| `~/.claude/skills/`               | ✅ native   | ✅ fallback | —       | ✅     |
| `~/.agents/skills/`               | —           | ✅ native | ✅ USER  | —     |
| `~/.config/opencode/skills/`      | —           | ✅ native | —        | —     |
| `~/.config/agents/skills/`        | —           | —        | —        | ✅ portable |
| `~/.config/goose/skills/`         | —           | —        | —        | ✅ native |

After running `setup.sh`, all paths symlink to `~/.agents/skills/` so every tool
reads from the same source.

## How Each Tool Discovers Global Instructions

| Path                                | Tool        |
|-------------------------------------|-------------|
| `~/.codex/AGENTS.md`               | Codex CLI   |
| `~/.claude/CLAUDE.md`              | Claude Code |
| `~/.config/opencode/AGENTS.md`     | OpenCode    |
| `~/.config/goose/.goosehints`      | Goose       |

All symlink to `~/.agents/instructions/AGENTS.md`.

## How Each Tool Discovers Global Agents

| Path                               | Tool          | Format |
|------------------------------------|---------------|--------|
| `~/.claude/agents/`               | Claude Code   | `.md` (Claude frontmatter: `tools`, `permissionMode`, `skills`) |
| `~/.config/opencode/agents/`      | OpenCode      | `.md` (OpenCode frontmatter: `mode`, `permission`) |
| `~/.codex/agents/`                | Codex CLI     | `.toml` |

## Setup

```bash
# One-time setup — creates all symlinks
chmod +x ~/.agents/setup.sh
~/.agents/setup.sh
```

## Per-Repo Setup (project-level cross-agent compatibility)

```bash
# Run inside any git repo to add .agents/skills symlink
chmod +x ~/.agents/add-repo.sh
~/.agents/add-repo.sh
```

This creates `.agents/skills/` → `.claude/skills/` symlink in the repo so Codex
can read project-level skills that were written for Claude Code.

## Installing Community Skills

```bash
# Via Codex's skill installer
$skill-installer mattpocock/skills/grill-me

# Via npx
npx skills@latest add mattpocock/skills/tdd

# Manual: clone and symlink/copy
git clone https://github.com/mattpocock/skills.git /tmp/mattpocock-skills
cp -r /tmp/mattpocock-skills/grill-me ~/.agents/skills/
```

Skills installed to `~/.agents/skills/` are instantly available in ALL agents.

### Vendored skills (pinned third-party)

Third-party skills we want everywhere are vendored by `vendor-skills.sh`, which copies them
verbatim from a pinned commit and writes a `VENDOR.md` (source, commit, license) beside each
`SKILL.md`. Never edit a vendored skill in place; layer your own skill on top instead.

| Skills | Source |
|--------|--------|
| `cypress-author`, `cypress-cloud-cli`, `cypress-docs`, `cypress-explain`, `cypress-tap` | [cypress-io/ai-toolkit](https://github.com/cypress-io/ai-toolkit) (MIT) — see the [Cypress AI Skills docs](https://docs.cypress.io/app/tooling/ai-skills) |

```bash
# Update: bump the commit in SOURCES, then
~/.agents/vendor-skills.sh
git -C ~/.agents diff -- skills/   # review upstream changes
~/.agents/setup.sh                 # link any new skills
```

Prerequisites: `cypress-tap` needs Cypress 15.21+ and a running `cypress open` session;
`cypress-cloud-cli` needs `npm i -g @cypress/cloud`, Node 22.21+, and `cy-cloud login`.

## Skill Format (agentskills.io standard)

```
skill-name/
├── SKILL.md          # Required: YAML frontmatter + instructions
├── scripts/          # Optional: executable code
├── references/       # Optional: documentation
└── assets/           # Optional: templates, resources
```

SKILL.md must have:
```markdown
---
name: skill-name
description: What this skill does and when to use it.
---

Step-by-step instructions...
```

## Multi-Layer Hub Architecture

```
~/.agents/                          ← Public Base Hub (repo-agnostic skills, instructions, agents)
├── skills/                         ← Universal skills (write-tests, review-pr, java-engineering, etc.)
├── agents/                         ← Global agent definitions (claude/, opencode/, codex/)
├── instructions/AGENTS.md          ← Global rules across all tools
└── setup.sh                        ← Composes public hub + work overlay

~/.agents-work/                     ← Private Work Overlay (optional, private company repo)
├── skills/                         ← Internal skills (company services, internal deployment, etc.)
├── context/                        ← Internal infrastructure maps, configs, and notes
└── agents/                         ← Internal custom subagents

<work-repo>/                        ← In-Repo Skills (service-specific)
├── .agents/skills/                 ← Native for Codex, OpenCode, Goose
└── .claude/skills/                 ← Native for Claude Code, OpenCode
```

When `setup.sh` runs:
1. All public skills from `~/.agents/skills/` are linked into tool directories (`~/.claude/skills/`, `~/.config/opencode/skills/`, `~/.codex/skills/`, etc.).
2. If `~/.agents-work/skills/` is present, private work skills are cleanly overlaid alongside public skills.
3. In-repo skills in any project repository are picked up automatically by all agents when working in that directory.

## Global vs Private vs Project-Specific Skills

- **Global Public skills** (`~/.agents/skills/`): Universal, repo-agnostic workflows usable in any repo by anyone (code quality, test writing, PR reviews, planning).
- **Private Work Overlay** (`~/.agents-work/skills/`): Company-internal workflows, proprietary APIs, and private infrastructure tooling that must never leak publicly.
- **In-Repo skills** (`<repo>/.agents/skills/` or `<repo>/.claude/skills/`): Service-specific conventions (e.g. scaffolding specific components or endpoints for that repo alone).
