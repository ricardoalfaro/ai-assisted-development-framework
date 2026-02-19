# Layer 6: Compounding

## Why This Layer Matters

Layer 6 transforms the AI from a stateless tool into a learning system. Without it, every session starts from zero -- mistakes repeat, patterns are rediscovered, and institutional knowledge stays in individual heads.

### What Goes Wrong Without Compounding

**Same mistakes repeated.** A developer spends an hour debugging a CORS issue. Two weeks later, another developer (or the same one) spends another hour on the same issue. The fix was never captured.

**Patterns rediscovered.** A good authentication pattern was implemented last month. This month, a new feature needs authentication, but nobody remembers the pattern. It gets reinvented differently.

**Knowledge stays in heads.** Senior developers carry patterns, anti-patterns, and domain expertise in their memory. When they are unavailable, that knowledge is inaccessible.

**No improvement over time.** Without capture and retrieval, the system does not compound. Session 100 is no better than session 1.

### The Core Insight

Compounding operates through a loop:

```
Work → Reflect → Extract → Store → Surface → Work (better)
```

Each iteration makes the next one easier. L6 builds the infrastructure for every step of this loop:
- **Reflect + Extract:** `reflection-loop` skill analyzes what happened
- **Store:** `compound-docs` skill writes structured entries to `knowledge/`
- **Surface:** `knowledge-searcher` agent (L3) retrieves entries in future sessions
- **Orchestrate:** `/compound` command ties the loop together

---

## What Must Be Considered

The framework defines five core concerns for Layer 6.

### 1. Learning Triggers

**Question:** When should knowledge be captured?

Two triggers: the `session-end-persist` hook fires automatically when a session ends (capturing metadata). The `/compound` command is invoked explicitly by the user (triggering analysis).

### 2. Knowledge Extraction

**Question:** How to distill learnings from sessions?

The `reflection-loop` skill reads available signals (session summary, git history, staged learnings) and applies extraction questions to identify what was learned. It produces candidate entries for user review.

### 3. Knowledge Organization

**Question:** How to categorize and structure knowledge?

Five categories from the framework: Patterns, Fixes, Decisions, Anti-Patterns, Domain Expertise. Each has a dedicated template in `appendix/knowledge-templates.md` and a directory in `knowledge/`. Plus Quick Capture for rapid, minimal entries.

### 4. Knowledge Retrieval

**Question:** How to surface relevant knowledge when needed?

The `knowledge-searcher` agent (L3) handles retrieval. It searches `knowledge/index.md` and category directories by keyword, ranks results, and returns structured summaries. Already built and integrated into research fan-outs.

### 5. Knowledge Quality

**Question:** How to ensure captured knowledge is accurate and useful?

The HITL step in `/compound` (Step 3) is the quality gate. The user confirms, edits, or skips each candidate. The quality filter in `reflection-loop` pre-screens for non-trivial, specific, future-valuable entries.

---

## The Scope Decision: 4 Components, Not 5

The component inventory lists 5 L6 components. After analysis, 4 are built and 1 is skipped.

| Component | Decision | Rationale |
|-----------|----------|-----------|
| `reflection-loop` skill | **Built** | Extraction brain -- no existing equivalent |
| `compound-docs` skill | **Built** | Entry creator -- no existing equivalent |
| `/compound` command-skill | **Built** | Orchestrates the compounding loop |
| `session-end-persist` hook | **Built** | Thin metadata capture on session end |
| `knowledge-search` skill | **Skipped** | Redundant -- `knowledge-searcher` agent (L3) already handles retrieval |

The `knowledge-searcher` agent was built in L3 specifically to search the knowledge base. Creating a `knowledge-search` skill on top would add a wrapper with no additional value. The agent is already listed in the orchestrator's Agent Directory and included in research fan-outs.

---

## How It Is Implemented with Claude Code Components

### Component 1: `/compound` Command-Skill

**What it is:** A skill at `skills/compound/SKILL.md` that the user invokes with `/compound`. It orchestrates the entire compounding loop in 5 steps: gather context, reflect, present to user, write entries, report.

**Why a command-skill:** Same pattern as L4 workflow commands. User-invokable, loaded on demand, follows the established SKILL.md format.

### Component 2: `reflection-loop` Skill

**What it is:** On-demand expertise at `skills/reflection-loop/SKILL.md` that analyzes session signals and produces candidate knowledge entries.

**Why a skill, not an agent:** Reflection requires the current session context -- what was discussed, what decisions were made, what problems were solved. Agents run in isolated contexts without access to this information. Skills operate in the parent context where session state is available.

### Component 3: `compound-docs` Skill

**What it is:** On-demand expertise at `skills/compound-docs/SKILL.md` that creates structured knowledge entries from confirmed candidates.

**Why a skill, not a template alone:** Templates define structure. The skill provides the logic: choosing between templates, naming files, numbering ADRs, updating the index, checking for duplicates. Templates are data; the skill is behavior.

### Component 4: `session-end-persist` Hook

**What it is:** A shell script at `.claude/hooks/session-end-persist.sh` that fires on the `Stop` event. Writes a staging file to `.claude/memory/learnings/`.

**Why thin:** Shell scripts cannot reason. They have no AI model access. The hook captures metadata (timestamp, session ID, path references); the AI does analysis when `/compound` runs. Same pattern as L3's `pre-compact-save` hook.

---

## The Compounding Loop

### End-to-End Flow

```
Session Work
    │
    ▼
session-end-persist hook ──► .claude/memory/learnings/ (staging)
    │
    ▼
User runs /compound
    │
    ├── Step 1: Gather context (staging area + session summary + git history)
    ├── Step 2: reflection-loop skill (analyze → candidate entries)
    ├── Step 3: Present to user (HITL confirmation)
    ├── Step 4: compound-docs skill (apply templates → write files)
    └── Step 5: Report (paths written, index updated)
    │
    ▼
knowledge/ populated
    │
    ▼
Next session: knowledge-searcher agent surfaces entries in research fan-outs
```

### What Feeds Into Reflection

| Signal | Source | Contains |
|--------|--------|----------|
| Session summary | `.claude/memory/session-summary.md` | Key decisions, files modified, pending work |
| Staged learnings | `.claude/memory/learnings/*.json` | Session metadata breadcrumbs |
| Git log | `git log --oneline -10` | What was committed |
| File changes | `git diff HEAD~5 --name-only` | Which files were touched |
| Checkpoints | `.claude/memory/checkpoints/` | Decision snapshots |

---

## L1-L6 Interaction

### Context Cost

`/compound` has low context impact compared to other workflow commands:

| Command | Context Impact | Reason |
|---------|---------------|--------|
| `/specify` | High (~14K tokens) | 7 agents in fan-out |
| `/review` | High (~18K tokens) | 9 agents in fan-out |
| `/plan` | Medium (~6K tokens) | 3 agents in fan-out |
| `/compound` | Low (~2-4K tokens) | In-context skills, no agents |

Safe to run at 75%+ context utilization. No agent fan-out means no large result sets re-entering the parent context.

---

## L2-L6 Interaction

### Knowledge in Research Fan-Outs

The orchestrator's L6 Integration section establishes the convention: always include `knowledge-searcher` in research fan-outs. This means every `/specify`, `/plan`, and `/propose` command checks the knowledge base for prior art before starting new work.

The compounding loop closes: `/compound` captures knowledge → `knowledge-searcher` surfaces it → the next workflow benefits.

---

## L3-L6 Interaction

### Two-Tier Architecture

L3 built the storage infrastructure; L6 fills it:

| Tier | Location | Git Status | Purpose | Built By |
|------|----------|------------|---------|----------|
| Staging | `.claude/memory/learnings/` | Gitignored | Raw session signals | L3 (dir), L6 (content) |
| Permanent | `knowledge/` | Committed | Structured entries | L3 (dir), L6 (content) |

The flow: `session-end-persist` hook writes to staging → `/compound` promotes to permanent.

### Existing L3 Components Used

- `knowledge-searcher` agent: retrieval half of the loop
- `knowledge/index.md`: entry point maintained by `compound-docs`
- `.claude/memory/learnings/`: staging area created by L3's `pre-compact-save` hook
- `session-memory` skill: session summary that `reflection-loop` reads

---

## L4-L6 Interaction

### `/compound` as Workflow Terminus

Every L4 workflow command already references `/compound` as the final step:

```
Greenfield:  /specify → /clarify → /plan → /approve → /work → /review → /compound
Brownfield:  /propose → ... → /archive → /compound
```

L4 built the command stubs (the flow diagrams). L6 builds the actual `/compound` skill that executes.

### Gate System

`/compound` has a gate-in (review complete, no P1 findings) and gate-out (knowledge indexed). This follows the same quality gate pattern established by L4's `quality-gates` rule.

---

## Components Deferred to Layer 7

| Component | Purpose | Why Deferred |
|-----------|---------|--------------|
| `/metrics` | View metrics dashboard | Needs measurement infrastructure |
| `/context-status` | Show context utilization | Needs measurement infrastructure |
| `/debug` | Show system state | Needs measurement infrastructure |
| `/trace` | Show decision history | Needs measurement infrastructure |
| `/diagnose` | Analyze failures | Needs measurement infrastructure |
| `/logs` | View execution history | Needs measurement infrastructure |

---

## Concern-to-Component Mapping

| L6 Concern | Primary Component | Secondary Component | Rationale |
|------------|-------------------|---------------------|-----------|
| Learning Triggers | `session-end-persist` hook | `/compound` command | Hook captures automatically; command triggers explicitly |
| Knowledge Extraction | `reflection-loop` skill | `/compound` Step 2 | Skill does analysis; command orchestrates |
| Knowledge Organization | `compound-docs` skill | `appendix/knowledge-templates.md` | Skill applies logic; templates define structure |
| Knowledge Retrieval | `knowledge-searcher` agent (L3) | `knowledge/index.md` | Agent searches; index catalogs |
| Knowledge Quality | `/compound` Step 3 (HITL) | `reflection-loop` quality filter | User confirms; skill pre-screens |

### The Key Architectural Insight

L6 follows the same principle as L1-L4: keep always-present components minimal and push detailed logic into on-demand components. The hook (~50 lines of shell) provides always-on session-end capture. The skills provide detailed extraction and documentation logic only when `/compound` is invoked. No new rules or agents are needed -- the existing infrastructure (quality gates, knowledge-searcher) already handles enforcement and retrieval.
