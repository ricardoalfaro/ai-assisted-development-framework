---
name: bootstrap
description: >
  Copy the AI-Assisted Development Framework into a target directory, creating
  a ready-to-use project configuration. Copies all portable components (skills,
  agents, rules, hooks, templates, knowledge, appendix) and creates memory
  directories. The CLAUDE.md will need project-specific customization after copy.
---

# /bootstrap -- Copy Framework to New Project

Copy the full framework into a target directory so it is ready for use with Claude Code.

## Usage

```
/bootstrap /path/to/target/directory
```

## What Gets Copied

| Component | Source | Destination | Notes |
|-----------|--------|-------------|-------|
| Plugin manifest | `.claude-plugin/` | `.claude-plugin/` | As-is |
| Rules | `.claude/rules/` | `.claude/rules/` | 4 rules (context-budget, model-selection, quality-gates, constitutional-compliance) |
| Hooks | `.claude/hooks/` | `.claude/hooks/` | 3 hook scripts |
| Hook settings | `.claude/settings.json` | `.claude/settings.json` | Hook registrations |
| CLAUDE.md | `CLAUDE.md` | `CLAUDE.md` | **Needs customization after copy** |
| Skills | `skills/` | `skills/` | All skills including this one |
| Agents | `agents/` | `agents/` | All agents by category |
| Knowledge | `knowledge/` | `knowledge/` | Index + existing entries |
| Templates | `templates/` | `templates/` | Output structure templates |
| Appendix | `appendix/` | `appendix/` | Reference materials |

## What Gets Created (Empty)

| Directory | Purpose |
|-----------|---------|
| `.claude/memory/checkpoints/` | Session checkpoint storage |
| `.claude/memory/learnings/` | Staged learnings before compounding |

## Procedure

1. **Validate target directory**
   - Confirm the target path was provided as an argument
   - Check if the target directory exists; if not, ask user if it should be created
   - Check if the target already has framework files; if so, warn about overwrite and ask for confirmation

2. **Locate the framework source**
   - The source is this project's root directory (where this skill lives)
   - Resolve the framework root from this skill's location: `../../` from `skills/bootstrap/`

3. **Copy all components**
   Run the following copy operations from the framework root to the target directory:
   ```bash
   cp -R .claude-plugin/ <target>/.claude-plugin/
   cp -R .claude/ <target>/.claude/
   cp CLAUDE.md <target>/CLAUDE.md
   cp -R skills/ <target>/skills/
   cp -R agents/ <target>/agents/
   cp -R knowledge/ <target>/knowledge/
   cp -R templates/ <target>/templates/
   cp -R appendix/ <target>/appendix/
   ```

4. **Create memory directories**
   ```bash
   mkdir -p <target>/.claude/memory/checkpoints
   mkdir -p <target>/.claude/memory/learnings
   ```

5. **Report results**
   List what was copied with a count of each component type:
   - Number of skills copied
   - Number of agents copied
   - Number of rules copied
   - Number of hook scripts copied
   - Number of knowledge entries copied
   - Number of templates copied

6. **Remind about CLAUDE.md**
   Always end with:
   > The CLAUDE.md has been copied but contains the generic framework description.
   > Run `/bootstrap` again or manually edit it to customize for your project.
   > Key sections to update: Project Overview, Architecture (L5 status), Conventions (stack-specific).

## Safeguards

- **Never overwrite without asking.** If the target has existing `.claude/`, `skills/`, or `CLAUDE.md`, warn the user and ask for confirmation before proceeding.
- **Never delete files in the target.** This is additive only — it copies framework files but never removes existing project files.
- **Preserve existing .gitignore.** If the target has a `.gitignore`, do not overwrite it. Instead, suggest adding `.claude/memory/` to it if not already present.

## After Bootstrap

1. **Customize CLAUDE.md** — Update the project overview, stack, and conventions for the specific project
2. **Implement L5** — Follow `appendix/integration-guide.md` if the project needs MCP or external tool integrations
3. **Start working** — Use `/specify` (greenfield) or `/propose` (brownfield) to begin
