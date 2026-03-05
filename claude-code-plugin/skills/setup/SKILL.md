---
name: setup
description: >
  Bootstrap project configuration after plugin installation.
  Copies non-portable components (rules, CLAUDE.md, knowledge structure, memory directories)
  that don't travel with the plugin. Safe to re-run -- skips existing files.
---

# /setup -- Bootstrap Project Configuration

Set up the AI-Assisted Development Framework in the current project after installing the plugin.

## Usage

```
/setup "My web app for managing recipes"   # With project description
/setup                                      # With placeholder description
```

## What This Does

The plugin carries skills, agents, hooks, templates, and appendix automatically. This command sets up the **non-portable components** that must live in your project directory.

| Step | Component | Destination |
|------|-----------|-------------|
| 1 | 4 rule files | `.claude/rules/` |
| 2 | CLAUDE.md | Project root |
| 3 | Knowledge directory structure | `knowledge/` |
| 4 | Memory directories | `.claude/memory/` |
| 5 | .gitignore suggestions | Displayed to user |

## Procedure

### Step 1: Copy Rule Files

Copy the 4 rule files from the plugin's `rules/` directory to the project's `.claude/rules/`:

- `context-budget.md` — L1 context awareness thresholds
- `model-selection.md` — L1 model tier guidance
- `quality-gates.md` — L4 phase transition requirements
- `constitutional-compliance.md` — L4 constitutional enforcement

**Resolve the plugin root:** Navigate from this skill's location (`../..` from `skills/setup/`) to find the plugin root directory. The rules are at `<plugin-root>/rules/`.

**Idempotency:**
- If the file does not exist in the project, copy it
- If the file exists and content is identical, skip it (report "already up to date")
- If the file exists but content differs, ask the user: "Rule `{name}` exists but differs from the plugin version. Overwrite? (y/n)"

```bash
mkdir -p .claude/rules/
# For each rule file:
cp <plugin-root>/rules/<rule>.md .claude/rules/<rule>.md
```

### Step 2: Generate CLAUDE.md

Generate CLAUDE.md from the plugin's template:

1. Read `<plugin-root>/templates/claude-md-template.md`
2. Replace `{PROJECT_DESCRIPTION}` with the user's description argument
3. If no description was provided, use `[TODO: Add your project description here]`
4. Write the result to `./CLAUDE.md`

**Idempotency:**
- If `CLAUDE.md` does not exist, create it
- If `CLAUDE.md` exists, ask: "CLAUDE.md already exists. Overwrite with plugin template? (y/n)"

### Step 3: Create Knowledge Directory Structure

```bash
mkdir -p knowledge/patterns
mkdir -p knowledge/fixes
mkdir -p knowledge/decisions
mkdir -p knowledge/anti-patterns
mkdir -p knowledge/domain-expertise
```

Copy `<plugin-root>/knowledge/index.md` to `knowledge/index.md` if it does not already exist.

**Idempotency:** Skip directories and files that already exist.

### Step 4: Create Memory Directories

```bash
mkdir -p .claude/memory/checkpoints
mkdir -p .claude/memory/learnings
```

**Idempotency:** `mkdir -p` is inherently idempotent.

### Step 5: Suggest .gitignore Additions

Check if `.gitignore` exists and whether it already contains `.claude/memory/`. If not, suggest:

```
# AI-Assisted Development Framework -- session state (local only)
.claude/memory/
```

Do not modify `.gitignore` automatically — only suggest the addition and let the user decide.

---

## Report

After completion, display a summary:

```
## Setup Complete

| Component | Status |
|-----------|--------|
| Rules (4) | Created / Already up to date / X created, Y skipped |
| CLAUDE.md | Generated with project description / Skipped (exists) |
| Knowledge structure | Created / Already exists |
| Memory directories | Created / Already exists |

### Next Steps
1. Review CLAUDE.md — verify project description and customize as needed
2. Add `.claude/memory/` to .gitignore if not already present
3. Start working — use `/specify` (greenfield) or `/propose` (brownfield)
4. Run `/help-ai-assisted-dev` for the full command reference
```

---

## Key Difference from /bootstrap

| Aspect | `/bootstrap` (repo users) | `/setup` (plugin users) |
|--------|--------------------------|------------------------|
| Context | User cloned the repo | User installed the plugin |
| What it copies | Entire framework (skills, agents, rules, hooks, templates, appendix) | Only non-portable components (rules, CLAUDE.md, knowledge, memory) |
| Source | Repo's `claude-code/` and `framework/` directories | Plugin's bundled `rules/`, `templates/`, `knowledge/` |
| Skills/agents | Copies them to project | Already available via plugin |
