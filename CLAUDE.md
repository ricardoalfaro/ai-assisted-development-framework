# 7-Layer AI-Assisted Development Framework

## Project Overview

This is a Claude Code plugin implementing the **7-Layer AI-Assisted Development Framework** -- a structured system that transforms AI assistants from stateless tools into compounding engineering systems.

- **Current state:** Layers 1-3 (Context Management, Orchestration, Memory) implemented
- **Full framework:** See `AI-ASSISTED-DEVELOPMENT-FRAMEWORK.md`
- **Plugin version:** 0.3.0

## Architecture

The framework is organized into 7 layers, each building on the one below:

| Layer | Name | Purpose |
|-------|------|---------|
| L7 | Measurement | Track, evaluate, optimize |
| L6 | Compounding | Learn from work, improve over time |
| L5 | Integration | Connect to external tools/services |
| L4 | Execution | Govern how work gets done |
| **L3** | **Memory** | **Persist state across sessions (active)** |
| **L2** | **Orchestration** | **Coordinate multiple agents/tasks (active)** |
| **L1** | **Context** | **Manage what the AI knows (active)** |

## Available Skills & Commands

| Name | Type | Description |
|------|------|-------------|
| `context-manager` | Skill | Monitor and optimize context window utilization |
| `orchestrator` | Skill | Route tasks to fan-out, pipeline, or iterative patterns |
| `session-memory` | Skill | Manage checkpoints, session state persistence |
| `error-recovery` | Skill | Handle failures, rollback, retry strategies |

> Commands (`/checkpoint`, `/rewind`, `/abort`) will be added in Layer 4.

## Available Agents

| Category | Agent | Purpose |
|----------|-------|---------|
| Research | `repo-analyst` | Analyze codebase structure and patterns |
| Research | `best-practices-researcher` | Find implementation patterns in codebase |
| Research | `framework-docs-researcher` | Look up framework documentation |
| Research | `git-history-analyzer` | Understand code evolution over time |
| Research | `knowledge-searcher` | Search knowledge base for past learnings |
| Orchestration | `fan-out-coordinator` | Run independent tasks in parallel |
| Orchestration | `pipeline-orchestrator` | Chain tasks in sequential phases |
| Orchestration | `iterative-retriever` | Refine output through improvement loops |
| Specification | `clarity-checker` | Flag ambiguous language in documents |
| Specification | `completeness-auditor` | Check document coverage and completeness |

> Additional agents (review, specification) will be added in Layer 4.

## Conventions

- **File naming:** kebab-case for all files and directories
- **Rules:** Always-active constraints in `.claude/rules/`
- **Skills:** On-demand expertise in `skills/{skill-name}/SKILL.md`
- **Agents:** Specialized sub-processes in `agents/{category}/{agent-name}/AGENT.md`
- **Specifications:** Feature specs in `specs/` (future)
- **Hooks:** Event-triggered scripts in `.claude/hooks/`
- **Knowledge:** Captured learnings in `knowledge/`
- **Memory:** Local session state in `.claude/memory/` (gitignored)
- **Templates:** Output structures in `templates/` (future)
- **Appendix:** Reference materials in `appendix/`

## Constitutional Summary

Four core principles govern all work in this project. These are awareness-level summaries -- enforcement happens in Layer 4.

1. **Spec-First:** No implementation without an approved specification
2. **Test-First:** Tests written and failing before implementation code
3. **Simplicity:** Choose the simplest solution that works; no premature abstraction
4. **Security:** OWASP Top 10 compliance required

See `appendix/constitutional-articles.md` for full articles with rationale, enforcement points, and exceptions.

## Context Awareness

This project practices token budget discipline:

- Check context utilization before large operations
- Prefer domain expertise skills over web search for stable knowledge
- Use targeted file reads (specific files, line ranges), not entire directories
- **75% utilization:** Suggest checkpoint, audit loaded components
- **85% utilization:** Save state immediately, compact after saving

Full policy: `.claude/rules/context-budget.md`
Model tiers: `.claude/rules/model-selection.md`

## Meta-Rules

- Keep this file under 200 lines -- currently at ~100 lines
- Link to detailed docs rather than embedding content
- Do not add content to this file without being asked
- When in doubt, create a new rule or skill rather than expanding this file
