# 7-Layer AI-Assisted Development Framework -- Claude Code Implementation

> This is the Claude Code implementation of the [7-Layer AI-Assisted Development Framework](../framework/AI-ASSISTED-DEVELOPMENT-FRAMEWORK.md).
> Generic framework docs are in `../framework/`.

## Project Overview

This is a Claude Code plugin implementing the **7-Layer AI-Assisted Development Framework** -- a structured system that transforms AI assistants from stateless tools into compounding engineering systems.

- **Current state:** Layers 1-4, 6-7 complete (all layers implemented; L5 skipped -- project-specific)
- **Full framework:** See `../framework/AI-ASSISTED-DEVELOPMENT-FRAMEWORK.md`
- **Plugin version:** 0.6.0

## Architecture

| Layer | Name | Purpose |
|-------|------|---------|
| **L7** | **Measurement** | **Track, evaluate, optimize (active)** |
| **L6** | **Compounding** | **Learn from work, improve over time (active)** |
| L5 | Integration | Connect to external tools/services (skipped -- project-specific) |
| **L4** | **Execution** | **Govern how work gets done (active)** |
| **L3** | **Memory** | **Persist state across sessions (active)** |
| **L2** | **Orchestration** | **Coordinate multiple agents/tasks (active)** |
| **L1** | **Context** | **Manage what the AI knows (active)** |

## Available Commands

Workflow commands implemented as skills at `.claude/skills/{name}/SKILL.md`:

| Command | Purpose | Workflow |
|---------|---------|----------|
| `/specify` | Create feature specification | Greenfield entry point |
| `/clarify` | Resolve spec ambiguities | Both workflows |
| `/plan` | Create implementation plan | Both workflows |
| `/work` | Execute implementation | Both workflows |
| `/review` | Multi-agent code review | Both workflows |
| `/propose` | Create change proposal | Brownfield entry point |
| `/archive` | Merge changes to source specs | Brownfield |
| `/approve` | HITL approval checkpoint | At quality gates |
| `/checkpoint` | Create named save point | Anytime |
| `/rewind` | Restore previous state | After errors |
| `/abort` | Graceful workflow termination | When needed |
| `/compound` | Capture session learnings for future sessions | End of session or workflow |
| `/metrics` | Full metrics dashboard | Anytime |
| `/context-status` | Context utilization snapshot | Anytime |
| `/debug` | System component inventory | Anytime |
| `/trace` | Decision history (current session) | Anytime |
| `/logs` | Execution history (across sessions) | Anytime |
| `/diagnose` | Failure analysis and recovery | After errors |
| `/help-ai-assisted-dev` | Command reference and decision guide | Anytime |
| `/start-development` | Guided walkthrough for new users | First time |
| `/update-me` | Session orientation for returning users | Session start |

**Workflows:**
- Greenfield: `/specify` → `/clarify` → `/plan` → `/approve` → `/work` → `/review` → `/compound`
- Brownfield: `/propose` → `/clarify` → `/plan` → `/approve` → `/work` → `/review` → `/archive` → `/compound`

## Available Skills

| Name | Layer | Description |
|------|-------|-------------|
| `context-manager` | L1 | Monitor and optimize context window utilization |
| `orchestrator` | L2 | Route tasks to fan-out, pipeline, or iterative patterns |
| `session-memory` | L3 | Manage checkpoints, session state persistence |
| `error-recovery` | L3 | Handle failures, rollback, retry strategies |
| `constitutional-check` | L4 | Validate artifacts against constitutional articles |
| `cross-validate` | L4 | Ensure consistency across spec/plan/code/tests |
| `human-checkpoint` | L4 | Define HITL approval points in workflows |
| `reflection-loop` | L6 | Extract patterns and learnings from sessions |
| `compound-docs` | L6 | Create structured knowledge entries |
| `eval-harness` | L7 | Collect and evaluate metrics from artifacts |

## Available Agents

| Category | Agents | Model |
|----------|--------|-------|
| Research (5) | `repo-analyst`, `best-practices-researcher`, `framework-docs-researcher`, `git-history-analyzer`, `knowledge-searcher` | haiku |
| Orchestration (3) | `fan-out-coordinator`, `pipeline-orchestrator`, `iterative-retriever` | haiku |
| Specification (4) | `clarity-checker`, `completeness-auditor`, `consistency-validator`, `testability-reviewer` | haiku |
| Review (9) | `security-sentinel`, `constitutional-checker`, `data-integrity-guardian` | sonnet |
| | `performance-oracle`, `accessibility-guardian`, `spec-compliance-reviewer`, `code-simplicity-reviewer`, `architecture-strategist`, `pattern-recognition-specialist` | haiku |

## Rules

| Rule | Layer | Purpose |
|------|-------|---------|
| `context-budget` | L1 | Enforce context awareness at 75%/85% thresholds |
| `model-selection` | L1 | Guide model tier selection (haiku/sonnet/opus) |
| `quality-gates` | L4 | Phase transition requirements (P1-P4 severity) |
| `constitutional-compliance` | L4 | Enforce constitutional articles at each phase |

## Conventions

- **File naming:** kebab-case for all files and directories
- **Rules:** Always-active constraints in `.claude/rules/`
- **Skills:** On-demand expertise in `.claude/skills/{skill-name}/SKILL.md`
- **Agents:** Specialized sub-processes in `agents/{category}/{agent-name}/AGENT.md`
- **Templates:** Output structures in `templates/` (implementation) and `../framework/templates/` (generic)
- **Specifications:** Feature specs in `specs/{feature}/`
- **Hooks:** Event-triggered scripts in `.claude/hooks/`
- **Knowledge:** Captured learnings in `knowledge/`
- **Memory:** Local session state in `.claude/memory/` (gitignored)
- **Appendix:** Reference materials in `appendix/` (implementation) and `../framework/appendix/` (generic)

## Constitutional Summary

Ten articles govern all work. Four core principles with awareness here; full enforcement via L4 quality gates and rules.

1. **Spec-First (I):** No implementation without an approved specification
2. **Test-First (II):** Tests written and failing before implementation code
3. **Simplicity (III):** Choose the simplest solution that works; no premature abstraction
4. **Security (V):** OWASP Top 10 compliance required

Full articles (I-X): `../framework/appendix/constitutional-articles.md`
Enforcement: `.claude/rules/constitutional-compliance.md`
Quality gates: `.claude/rules/quality-gates.md`

## Context Awareness

- Check context utilization before large operations
- Prefer domain expertise skills over web search for stable knowledge
- Use targeted file reads (specific files, line ranges), not entire directories
- **75% utilization:** Suggest checkpoint, audit loaded components
- **85% utilization:** Save state immediately, compact after saving
- **End of session:** Run `/compound` to extract patterns, decisions, and fixes into `knowledge/` — the `knowledge-searcher` agent surfaces these in future sessions

Full policy: `.claude/rules/context-budget.md`
Model tiers: `.claude/rules/model-selection.md`

## Setup Utility

| Command | Purpose |
|---------|---------|
| `/bootstrap <path> "<description>"` | Copy the framework to a new project directory |
| `/bootstrap --sync <path>` | Sync framework updates to an existing project |

`/bootstrap` is **not a framework skill** -- it is a project-level utility for setting up and updating the framework in other directories. Sync mode updates skills, rules, hooks, agents, templates, and appendix while preserving project-specific files (CLAUDE.md, knowledge/, memory/). When the project is converted to a distributable plugin (see `docs/plugin-conversion-guide.md`), `/bootstrap` will be replaced by a proper `/setup` skill within the plugin installation flow.

## Meta-Rules

- Keep this file under 200 lines -- currently at ~148 lines
- Link to detailed docs rather than embedding content
- Do not add content to this file without being asked
- When in doubt, create a new rule or skill rather than expanding this file
