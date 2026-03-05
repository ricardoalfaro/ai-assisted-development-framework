# AI-Assisted Development Framework -- Monorepo

This repository contains two parts:

## `framework/`

The generic, tool-agnostic **7-Layer AI-Assisted Development Framework**. Theory, reference materials, and templates that apply to any AI coding tool (Claude Code, Codex CLI, Gemini CLI, Qwen CLI, Ollama, etc.).

- Start with `framework/AI-ASSISTED-DEVELOPMENT-FRAMEWORK.md`
- Reference materials in `framework/appendix/`
- Layer deep-dives in `framework/docs/`
- Output templates in `framework/templates/`
- Implementation examples in `framework/examples/`

## `claude-code/`

A complete **Claude Code implementation** of the framework. 24 skills (slash commands), 21 agents, 4 rules, 3 hooks, and a knowledge base with 13 entries. This is the **development source**.

- Open `claude-code/` as your project directory in Claude Code to use the implementation
- Run `/help-ai-assisted-dev` for the command reference
- Run `/bootstrap <path> "description"` to set up the framework in a new project

## `claude-code-plugin/`

The **distributable Claude Code plugin**, built from `claude-code/` and `framework/` via `scripts/build-plugin.sh`. Self-contained — all framework dependencies are bundled with no `../framework/` references.

- **Do not edit directly** — edit sources in `claude-code/` or `framework/`, then rebuild
- Rebuild: `./scripts/build-plugin.sh`
- After installing the plugin, run `/setup` to bootstrap project configuration
