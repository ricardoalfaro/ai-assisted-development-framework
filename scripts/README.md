# Scripts

Build tooling for the distributable Claude Code plugin.

## Contents

| File | Purpose |
|------|---------|
| `build-plugin.sh` | Assembles `claude-code-plugin/` from three sources: `claude-code/`, `framework/`, and `plugin-sources/` |
| `plugin-sources/` | Source files that only exist in the plugin (not in `claude-code/` or `framework/`) |

## plugin-sources/

These files are unique to the plugin distribution and don't have equivalents in the development source:

| File | Why it exists |
|------|---------------|
| `.claude-plugin/plugin.json` | Plugin manifest with author, license, and hooks path |
| `hooks/hooks.json` | Hook config in plugin format (uses `${CLAUDE_PLUGIN_ROOT}` paths) |
| `skills/setup/SKILL.md` | `/setup` command — replaces `/bootstrap` for plugin users |
| `templates/claude-md-template.md` | Plugin version of the CLAUDE.md template (no `../framework/` references) |
| `knowledge/index.md` | Starter knowledge base template with empty categories |
| `CLAUDE.md` | Plugin-oriented CLAUDE.md (self-contained, no external references) |

## Usage

From the repository root:

```bash
./scripts/build-plugin.sh
```

This cleans and rebuilds `claude-code-plugin/` entirely. Do not edit `claude-code-plugin/` directly — edit sources in `claude-code/`, `framework/`, or `scripts/plugin-sources/`, then rebuild.
