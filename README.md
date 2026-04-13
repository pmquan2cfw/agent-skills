# CFW Shared Skills

Shared skill source for CFW repos. Install skills globally or per-project using the `npx skills` CLI.

## Layout

- Shared skills live in `skills/<skill-name>/`.
- A directory is installable only when `skills/<skill-name>/SKILL.md` exists.
- Skills follow the [Agent Skills spec](https://github.com/vercel-labs/skills) — fully compatible with `npx skills`.

## Install

```bash
# Project-level install (./<agent>/skills/)
npx skills add pmquan2cfw/agent-skills

# Global install (~/<agent>/skills/)
npx skills add pmquan2cfw/agent-skills -g

# Preview available skills first
npx skills add pmquan2cfw/agent-skills --list
```

## Manage

```bash
npx skills list          # List installed skills
npx skills update       # Update all skills
npx skills remove       # Remove interactively
```

## Available Skills

| Skill | Purpose |
|-------|---------|
| `commit` | Create commits with conventional format and issue references |
| `create-branch` | Create git branches following CFW naming conventions |
| `code-simplifier` | Simplify and refactor code for clarity and maintainability |
| `doc` | Read/create/edit `.docx` documents |
| `doc-coauthoring` | Co-author documentation with structured workflows |
| `iterate-pr` | Fix CI failures and review feedback iteratively until checks pass |
| `pdf` | Read/create/edit PDF files with visual layout fidelity |
| `pr-writer` | Write and edit pull requests following CFW conventions |
| `release` | Manage the full release flow from sit to UAT and PROD |
| `review` | Review code changes and identify high-confidence bugs |
| `slides` | Create/edit `.pptx` presentations with layout helpers |
| `spreadsheet` | Create/edit `.xlsx` files with formula-aware workflows |

### Planning Skills

| Skill | Purpose |
|-------|---------|
| `ep-using-epic-planner` | Entrypoint/router for the EP planning family; decides which `ep-*` skill should run next |
| `ep-epic-prd` | Create/refine `/epics/<epic-name>/epic.md` from raw inputs and repo context |
| `ep-epic-arch` | Create/refine `/epics/<epic-name>/arch.md` from the epic PRD and repo context |
| `ep-feature-prd` | Create/refine `/epics/<epic-name>/features/<feature-slug>/prd.md` from epic artifacts |
| `ep-feature-implementation` | Create/refine `/epics/<epic-name>/features/<feature-slug>/implementation-plan.md` |
| `ep-feature-issue-plan` | Create/refine `project-plan.md` and `issues-checklist.md` for a feature |
| `ep-feature-test-plan` | Create/refine `test-strategy.md`, `test-issues-checklist.md`, and `qa-plan.md` |

## Recommended External Skills

Install additional skills from the community. Browse all skills at [skills.sh](https://skills.sh/).

### Discovery

```bash
npx skills add vercel-labs/skills --skill find-skills   # Discover and install skills from the ecosystem
npx skills add vercel-labs/opensrc                      # Search and explore open source repositories
```

### Browser & Testing

```bash
npx skills add vercel-labs/agent-browser             # Automate browsers and desktop apps (VS Code, Slack, Figma, etc.)
npx skills add vercel-labs/agent-browser --skill dogfood   # Self-testing tool for agent-browser
npx skills add vercel-labs/webreel                   # Record and replay browser sessions as shareable videos
```

### Design & Frontend

```bash
npx skills add vercel-labs/agent-skills --skill web-design-guidelines   # Design principles and guidelines
npx skills add vercel-labs/agent-skills --skill frontend-design         # Frontend design skills
npx skills add antfu/skills                      # Curated collection (Vue, React, TypeScript, tooling)
```

### Development Workflow

```bash
# Superpowers — TDD, brainstorming, subagent-driven development
# Installation varies by platform:
#   Claude Code (marketplace): /plugin install superpowers@claude-plugins-official
#   Claude Code (manual): /plugin marketplace add obra/superpowers-marketplace && /plugin install superpowers@superpowers-marketplace
#   Cursor: /add-plugin superpowers
#   Codex: Fetch https://raw.githubusercontent.com/obra/superpowers/refs/heads/main/.codex/INSTALL.md
#   OpenCode: Fetch https://raw.githubusercontent.com/obra/superpowers/refs/heads/main/.opencode/INSTALL.md
#   GitHub Copilot CLI: copilot plugin marketplace add obra/superpowers-marketplace && copilot plugin install superpowers@superpowers-marketplace
npx skills add obra/superpowers
```

### Infrastructure & Data

```bash
npx skills add vercel-labs/portless                     # Expose local ports to the internet (tunnel)
npx skills add planetscale/database-skills --skill postgres   # PostgreSQL queries, schema, migrations
```
