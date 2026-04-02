# AI-Assisted Development Framework

> [Version en espanol](README.es.md)

A structured system that transforms AI coding assistants from stateless tools into **compounding engineering systems** — where each unit of work makes subsequent work easier.

Built on a 7-Layer Architecture that works with any AI coding tool. Includes a complete Claude Code implementation with 33 skills, 21 agents, 4 rules, and 3 hooks.

## Repository Structure

```
├── framework/              # Generic, tool-agnostic framework
├── claude-code/            # Claude Code implementation (development source)
├── claude-code-plugin/     # Distributable Claude Code plugin (built output)
└── scripts/                # Build tooling
```

## The 7-Layer Architecture

| Layer | Name | Purpose |
|-------|------|---------|
| L1 | Context | Manage what the AI knows at any moment |
| L2 | Orchestration | Coordinate multiple agents and tasks |
| L3 | Memory | Persist state across sessions |
| L4 | Execution | Govern workflows and quality gates |
| L5 | Integration | Connect to external tools (project-specific) |
| L6 | Compounding | Learn from work, improve over time |
| L7 | Measurement | Track, evaluate, and optimize effectiveness |

These are infrastructure layers, not sequential steps — all active layers operate simultaneously.

---

## Installation

There are two ways to use the Claude Code implementation:

### Option A: Install as a Claude Code Plugin (Recommended)

Best for: **Adding the framework to an existing project** without copying files into your repo.

```bash
# Step 1: Register the repo as a local marketplace
claude plugin marketplace add /path/to/ai-assisted-development-framework

# Step 2: Install the plugin by name (see scopes below)
claude plugin install ai-dev-framework

# Step 3: Inside your project, run setup to bootstrap config
/setup "My project description here"
```

**Installation scopes:** By default, the plugin installs at `user` scope — available in **all projects and directories**. Use `--scope` to limit where it applies:

| Scope | Flag | Effect |
|-------|------|--------|
| `user` | (default) | Available in all projects on your machine |
| `project` | `--scope project` | Only this project, shared with team via `.claude/settings.json` |
| `local` | `--scope local` | Only this project, just for you (gitignored) |

```bash
# Example: install only for the current project
claude plugin install ai-dev-framework --scope project
```

`/setup` creates the non-portable components in your project:
- `.claude/rules/` — 4 rule files (context budget, model selection, quality gates, constitutional compliance)
- `CLAUDE.md` — Project-specific instructions generated from a template
- `knowledge/` — Directory structure for captured learnings
- `.claude/memory/` — Local session state directories

Skills, agents, hooks, templates, and reference docs are already available through the plugin — they don't need to be copied.

### Option B: Clone and Use `claude-code/` Directly

Best for: **Developing the framework itself**, or if you want the framework files committed into your repo.

```bash
# Clone the repository
git clone https://github.com/rodhappi/ai-assisted-development-framework.git

# Open the claude-code directory as your project in Claude Code
cd ai-assisted-development-framework/claude-code

# Use /bootstrap to copy the framework into a new project
/bootstrap /path/to/my-project "My project description here"

# Or sync updates to an existing project
/bootstrap --sync /path/to/my-project
```

`/bootstrap` copies the full framework (skills, rules, hooks, agents, templates, appendix, knowledge base) into the target directory and generates a project CLAUDE.md.

---

## Getting Started

After installation, these commands will orient you:

| Command | When to Use |
|---------|-------------|
| `/start-development` | First time — guided walkthrough of the framework |
| `/update-me` | Returning to a project — shows where you left off |
| `/help-ai-assisted-dev` | Anytime — command reference and decision guide |

## Workflows

### Greenfield (New Feature)

```
/specify → /clarify → /plan → /approve → /work → /review → /compound
```

1. **`/specify`** — Create a feature specification with automated quality checks
2. **`/clarify`** — Resolve ambiguities and `[NEEDS CLARIFICATION]` markers
3. **`/plan`** — Generate an implementation plan with task breakdown
4. **`/approve`** — Human-in-the-loop approval before implementation
5. **`/work`** — Execute implementation (test-first, one task at a time)
6. **`/review`** — Multi-agent code review (security, performance, accessibility, compliance)
7. **`/compound`** — Capture learnings into the knowledge base

### Brownfield (Modify Existing)

```
/propose → /clarify → /plan → /approve → /work → /review → /archive → /compound
```

Starts with `/propose` (change proposal with impact analysis) and ends with `/archive` (merges changes back to source specs).

## All Commands

| Command | Purpose |
|---------|---------|
| **Workflow** | |
| `/specify` | Create feature specification |
| `/propose` | Create change proposal for existing system |
| `/clarify` | Resolve spec ambiguities |
| `/plan` | Create implementation plan |
| `/approve` | Human-in-the-loop approval |
| `/work` | Execute implementation |
| `/review` | Multi-agent code review |
| `/archive` | Merge changes to source specs |
| `/compound` | Capture session learnings |
| **State Management** | |
| `/checkpoint` | Create named save point |
| `/rewind` | Restore previous state |
| `/abort` | Graceful workflow termination |
| **Diagnostics** | |
| `/context-status` | Context window utilization |
| `/metrics` | Full metrics dashboard |
| `/debug` | System component inventory |
| `/trace` | Decision history (current session) |
| `/logs` | Execution history (across sessions) |
| `/diagnose` | Failure analysis and recovery |
| **Help** | |
| `/help-ai-assisted-dev` | Command reference |
| `/start-development` | Guided first-time walkthrough |
| `/update-me` | Session orientation for returning users |

## Agents

21 specialized agents organized by category:

| Category | Agents | Model |
|----------|--------|-------|
| Research (5) | repo-analyst, best-practices-researcher, framework-docs-researcher, git-history-analyzer, knowledge-searcher | haiku |
| Orchestration (3) | fan-out-coordinator, pipeline-orchestrator, iterative-retriever | haiku |
| Specification (4) | clarity-checker, completeness-auditor, consistency-validator, testability-reviewer | haiku |
| Review (9) | security-sentinel, constitutional-checker, data-integrity-guardian (sonnet); performance-oracle, accessibility-guardian, spec-compliance-reviewer, code-simplicity-reviewer, architecture-strategist, pattern-recognition-specialist (haiku) |

## Constitutional Governance

Ten articles govern all work. The four core principles:

1. **Spec-First (Article I)** — No implementation without an approved specification
2. **Test-First (Article II)** — Tests written and failing before implementation code
3. **Simplicity (Article III)** — Choose the simplest solution that works
4. **Security (Article V)** — OWASP Top 10 compliance required

Quality gates enforce these at phase transitions. P1 (critical) findings block progress.

---

## For Framework Developers

The `claude-code-plugin/` directory is a **build artifact** — do not edit it directly.

```bash
# Edit sources in claude-code/ or framework/, then rebuild
./scripts/build-plugin.sh
```

The build script assembles the plugin from three sources:
- `claude-code/` — skills, agents, hooks, appendix, templates
- `framework/` — appendix, templates, docs (layer deep-dives)
- `scripts/plugin-sources/` — plugin-specific files (plugin.json, hooks.json, `/setup` skill, CLAUDE.md)

It resolves all `../framework/` references to local paths so the plugin is fully self-contained.

## Framework Documentation

For the tool-agnostic framework theory and implementation guides for other tools:

- [Framework Overview](framework/AI-ASSISTED-DEVELOPMENT-FRAMEWORK.md) — Full framework document (3 chapters)
- [Layer Deep-Dives](framework/docs/) — Detailed docs for each layer
- [Constitutional Articles](framework/appendix/constitutional-articles.md) — Full governance rules
- [Examples](framework/examples/) — Implementation starters for Codex CLI, Gemini CLI, Qwen CLI, and Ollama

## License

MIT
