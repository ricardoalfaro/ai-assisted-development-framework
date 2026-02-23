# Plugin Conversion Guide

> Reference for converting this project configuration into a formal distributable Claude Code plugin. Not yet implemented -- saved for future use.

## Current State

The framework works as a **project configuration**: when you open this repo with Claude Code, everything is auto-discovered (CLAUDE.md, rules, skills, agents, hooks). No installation step needed.

## What a Formal Plugin Requires

To make it installable via `/plugin install` into other projects:

### Gap Analysis

| Aspect | Current State | Plugin Requirement | Gap |
|--------|--------------|-------------------|-----|
| `plugin.json` | name, version, description | Needs author, repository, license, keywords, explicit agent paths | Small update |
| Skills | `.claude/skills/{name}/SKILL.md` | Same structure | None |
| Agents | `agents/{category}/{name}/AGENT.md` (nested) | Needs explicit paths in manifest (nested dirs may not auto-discover) | Add paths to plugin.json |
| Rules | `.claude/rules/*.md` | **Rules don't travel with plugins** -- project-level only | Need `/setup` skill |
| CLAUDE.md | Project instructions at root | **CLAUDE.md doesn't travel with plugins** | Need `/setup` skill |
| Hooks | `.claude/settings.json` format | Plugins use `hooks/hooks.json` inside plugin dir | Reformat + move scripts |
| Knowledge | `knowledge/` at root | Not a standard plugin component | `/setup` creates structure |

### Key Insight

**Rules, CLAUDE.md, and project-level hooks are the backbone of L1 and L4 but don't travel with plugin installations.** The solution is a hybrid: plugin for portable components + a `/setup` command-skill that bootstraps project-specific config into the target directory.

### Current Workaround: `/bootstrap`

Before plugin conversion, the framework uses `/bootstrap <path>` (see `skills/bootstrap/SKILL.md`) to copy the entire project configuration into other directories. This is a project-level utility, not a framework skill -- it exists only because the framework is not yet a formal plugin. During plugin conversion, `/bootstrap` should be **removed** and replaced by the `/setup` skill described in step 3 below. The key difference: `/bootstrap` copies everything from this repo; `/setup` bootstraps only the project-specific config that doesn't travel with a plugin installation (rules, CLAUDE.md, knowledge structure, memory directories).

## Conversion Steps

### 1. Expand `plugin.json`

Add author, repository, license, keywords, and explicit component paths:

```json
{
  "name": "ai-dev-framework",
  "version": "1.0.0",
  "description": "7-Layer AI-Assisted Development Framework",
  "author": { "name": "...", "url": "..." },
  "repository": "https://github.com/.../ai-assisted-development-framework",
  "license": "MIT",
  "keywords": ["framework", "ai-development", "orchestration", "compounding"],
  "hooks": "./hooks/hooks.json"
}
```

### 2. Create `hooks/hooks.json`

Convert from `.claude/settings.json` format to plugin hook format:

```json
{
  "SessionStart": [{ "matcher": "", "hooks": [{ "type": "command", "command": "${CLAUDE_PLUGIN_ROOT}/hooks/scripts/session-start.sh", "timeout": 5 }] }],
  "PreCompact": [{ "matcher": "", "hooks": [{ "type": "command", "command": "${CLAUDE_PLUGIN_ROOT}/hooks/scripts/pre-compact-save.sh", "timeout": 10 }] }],
  "Stop": [{ "matcher": "", "hooks": [{ "type": "command", "command": "${CLAUDE_PLUGIN_ROOT}/hooks/scripts/session-end-persist.sh", "timeout": 5 }] }]
}
```

Move scripts from `.claude/hooks/` to `hooks/scripts/`.

### 3. Create `/setup` Command-Skill

`.claude/skills/setup/SKILL.md` that bootstraps project config:
- Copy rule files to target `.claude/rules/`
- Generate starter CLAUDE.md
- Create `knowledge/` directory structure with index.md
- Create `.claude/memory/` directories
- Idempotent (checks if already set up)

### 4. Create Marketplace Repository

Separate repo with `.claude-plugin/marketplace.json`:

```json
{
  "plugins": {
    "ai-dev-framework": {
      "source": { "source": "github", "repo": "owner/ai-assisted-development-framework" },
      "description": "7-Layer AI-Assisted Development Framework"
    }
  }
}
```

Users install via:
```
/plugin marketplace add owner/marketplace-repo
/plugin install ai-dev-framework@marketplace-name
```

### 5. Add README.md

What it is, how to install, available commands, quick start.

### 6. Version Bump to 1.0.0

First distributable release.

## Verification

1. `claude --plugin-dir .` to test local loading
2. `/plugin` > Errors tab for issues
3. `/setup` in fresh directory to test bootstrapping
4. Check skill namespace: `/ai-dev-framework:debug`
5. Test marketplace install flow

## Distribution

- **Official marketplace:** Submit to `claude-plugins-official` (Anthropic-maintained)
- **Self-hosted:** Create own marketplace repo on GitHub, share the `owner/repo` URL
- **Local testing:** `claude --plugin-dir /path/to/plugin`
