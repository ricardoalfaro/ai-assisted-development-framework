# Layer 7: Measurement

## Why This Layer Matters

Layer 7 makes system state visible. Without it, the framework operates blind -- there is no way to know if context is exhausted, if compounding is working, if quality gates are effective, or why something failed.

### What Goes Wrong Without Measurement

**Silent context exhaustion.** A session degrades because context is at 90%, but nobody knows until responses become incoherent. By then, work may be lost.

**No feedback on compounding.** Knowledge entries are captured in L6, but without metrics there is no way to know if they are being reused, if categories are balanced, or if capture quality is adequate.

**Blind troubleshooting.** When something fails, there is no structured way to investigate. Developers resort to scrolling through conversation history instead of querying checkpoints and error states.

**Invisible improvement.** The framework may be getting better over time -- or worse. Without measurement, there is no evidence either way.

### The Core Insight

Measurement operates in two modes:

1. **Diagnostic (point-in-time):** What is happening right now? Six commands answer specific questions about the current state.
2. **Evaluative (aggregate):** How is the system performing overall? The `eval-harness` skill collects metrics from artifacts that already exist.

Both modes follow the same principle: **compute on-demand from existing artifacts**. No metrics database. No persistent store. No additional infrastructure.

---

## What Must Be Considered

The framework defines five core concerns for Layer 7.

### 1. Metrics Definition

**Question:** What should be measured?

The `appendix/metrics-catalog.md` defines 24 metrics across 5 categories: Context, Quality, Compounding, Efficiency, Human-AI Collaboration. L7 does not add new metrics -- it implements the collection and display mechanisms for the metrics already defined.

### 2. Data Collection

**Question:** How to gather metric data?

Every metric derives from artifacts that already exist in the project: git log, knowledge/index.md, checkpoints, session-summary, settings.json. The `eval-harness` skill defines collection protocols for each metric category. No new data stores are created.

### 3. Analysis

**Question:** How to interpret metric values?

Three fidelity levels classify each metric's reliability:
- **Available:** Directly computable with confidence
- **Estimable:** Approximated from artifacts with caveats
- **Unavailable:** Requires instrumentation that does not exist

Honest labeling prevents false confidence. An "N/A" is better than a fabricated number.

### 4. Feedback Loops

**Question:** How do metrics drive improvement?

The metrics dashboard (`/metrics`) highlights Warning and Critical metrics with suggested actions. These connect back to existing framework mechanisms: context-manager for optimization, error-recovery for failures, knowledge entries for compounding. The measurement loop is: measure → identify issues → use existing tools to fix → re-measure.

### 5. Human Feedback

**Question:** How do humans interact with measurement?

All six diagnostic commands are user-invoked. There are no automatic alerts or dashboards. The user decides when to check system state. This follows the framework's HITL philosophy: the AI provides information, the human decides what to do.

---

## The Scope Decision: 7 Components

| Component | Type | Purpose |
|-----------|------|---------|
| `eval-harness` | Skill | Measurement foundation -- metric collection protocols |
| `/metrics` | Command-Skill | Full metrics dashboard |
| `/context-status` | Command-Skill | Context utilization snapshot |
| `/debug` | Command-Skill | System component inventory |
| `/trace` | Command-Skill | Decision history (current session) |
| `/logs` | Command-Skill | Execution history (across sessions) |
| `/diagnose` | Command-Skill | Failure analysis and recovery suggestions |

No new agents, rules, hooks, or templates. All 7 components are skills.

---

## How It Is Implemented with Claude Code Components

### Component 1: `eval-harness` Skill

**What it is:** On-demand expertise at `skills/eval-harness/SKILL.md` that collects metrics from existing artifacts using 5 category-specific protocols.

**Why a skill, not an agent:** Metrics collection needs to read the same artifacts that are in the current context (session-summary, loaded components). Agents run in isolated contexts. Skills operate in the parent context where this information is available.

**Relationship to `/metrics`:** Same as `reflection-loop` is to `/compound`. The foundation skill knows HOW to collect each metric category. The command-skill orchestrates when and how to present results.

### Components 2-7: Command-Skills

Each diagnostic command follows the same pattern: a skill at `skills/{name}/SKILL.md` that the user invokes directly.

| Command | Question | Primary Sources | Context Cost |
|---------|----------|-----------------|-------------|
| `/metrics` | How is the system performing? | All sources via eval-harness | ~4-8K tokens |
| `/context-status` | How loaded is the context? | context-manager heuristic | ~1-2K tokens |
| `/debug` | What is active right now? | plugin.json, settings, dirs | ~1-2K tokens |
| `/trace` | How did we get here? | checkpoints, summary, git | ~2-4K tokens |
| `/logs` | What happened recently? | learnings, summary, git | ~2-4K tokens |
| `/diagnose` | Why did this fail? | checkpoints, knowledge base | ~3-6K tokens |

---

## The Measurement Philosophy

### 1. Compute On-Demand, No Metrics Database

Every metric derives from artifacts that already exist. Git log shows commit history. Knowledge/index.md shows entry counts. Checkpoints show decision history. Session-summary shows current state.

There is no `.claude/memory/metrics/` directory. No time-series database. No persistent metric store. This follows the Simplicity principle (Article III).

### 2. Point-in-Time Snapshots, Not Historical Trends

L7 commands show current state. Trend metrics (rework rate, task velocity) require time-series data that does not exist. These are reported as "N/A -- requires historical data" rather than fabricated numbers.

### 3. Honest Fidelity Labeling

Each metric is tagged with its fidelity level:
- **Available:** The number is computed directly and reliable
- **Estimable:** The number is an approximation with known limitations
- **Unavailable:** The number cannot be computed from existing artifacts

This prevents false confidence. Users know exactly what to trust.

---

## Command Responsibility Partitioning

Each command answers one question. No overlap.

```
/metrics          "How is the system performing?"     (aggregate view)
/context-status   "How loaded is the context?"        (L1 focus)
/debug            "What is active right now?"         (component inventory)
/trace            "How did we get here?"              (decision timeline)
/logs             "What happened recently?"           (execution history)
/diagnose         "Why did this fail?"                (failure analysis)
```

The partitioning ensures users know which command to reach for in each situation.

---

## L1-L7 Interaction

### Context Cost of Measurement Commands

All measurement commands are designed to be low-cost:

| Command | Context Cost | Safe At |
|---------|-------------|---------|
| `/context-status` | ~1-2K tokens | Any utilization |
| `/debug` | ~1-2K tokens | Any utilization |
| `/trace` | ~2-4K tokens | Below 85% |
| `/logs` | ~2-4K tokens | Below 85% |
| `/diagnose` | ~3-6K tokens | Below 75% |
| `/metrics` | ~4-8K tokens | Below 75% |

When context is above 85%, `/context-status` is the only measurement command that should be used freely.

---

## L2-L7 Interaction

### Orchestrator Integration

The orchestrator's L7 Integration section establishes two conventions:
1. Measurement commands are safe alongside other work (no agent fan-out)
2. Run `/context-status` before large fan-outs when utilization is unknown

---

## L3-L7 Interaction

### Reading From Memory Infrastructure

L7 reads the same memory infrastructure that L3 built:

| L3 Component | L7 Usage |
|-------------|----------|
| `.claude/memory/session-summary.md` | `/trace`, `/logs`, `/diagnose` read session state |
| `.claude/memory/checkpoints/` | `/trace`, `/diagnose` read decision and error history |
| `.claude/memory/learnings/` | `/logs` reads session-end breadcrumbs |
| `knowledge/index.md` | `eval-harness` counts entries; `/diagnose` checks anti-patterns |

L7 is read-only with respect to L3 infrastructure. It never writes to memory directories.

---

## L4-L7 Interaction

### Quality Gate Metrics

The `eval-harness` estimates quality gate pass rates from checkpoint history. This provides feedback on whether L4's quality gates are effective.

---

## L6-L7 Interaction

### Compounding Metrics

The `eval-harness` measures compounding effectiveness:
- Knowledge entry count (from `knowledge/index.md`)
- Knowledge by category (from index sections)
- Growth rate (from git history of knowledge/ directory)
- Quick captures pending expansion (from index "Needs Expansion" section)

These metrics tell the user whether `/compound` is being used effectively.

---

## Framework Complete

Layer 7 is the final layer. With L1-L4, L6-L7 implemented (L5 skipped as project-specific), the framework covers:

| Layer | Status | What It Provides |
|-------|--------|-----------------|
| L1 | Complete | Context awareness, token budget discipline |
| L2 | Complete | Multi-agent orchestration patterns |
| L3 | Complete | Session persistence, checkpoints, knowledge storage |
| L4 | Complete | Workflow governance, quality gates, constitutional compliance |
| L5 | Skipped | (Project-specific MCP configurations) |
| L6 | Complete | Knowledge capture, compounding loop |
| L7 | Complete | Measurement, diagnostics, observability |

The system can now: manage its context (L1), coordinate agents (L2), persist across sessions (L3), govern work quality (L4), learn from outcomes (L6), and measure its own effectiveness (L7).

---

## Concern-to-Component Mapping

| L7 Concern | Primary Component | Secondary Component | Rationale |
|------------|-------------------|---------------------|-----------|
| Metrics Definition | `appendix/metrics-catalog.md` | `eval-harness` | Catalog defines; harness collects |
| Data Collection | `eval-harness` skill | Existing artifacts | Skill reads; artifacts provide data |
| Analysis | `eval-harness` fidelity levels | `/metrics` dashboard | Harness classifies; dashboard displays |
| Feedback Loops | `/metrics` alerts | `context-manager`, `error-recovery` | Dashboard identifies; existing skills fix |
| Human Feedback | All 6 command-skills | User invocation | Commands report; user decides |

### The Key Architectural Insight

L7 follows the same principle as L1-L6: keep always-present components minimal and push detailed logic into on-demand components. There are zero new rules, agents, hooks, or templates. All 7 components are skills -- loaded only when invoked. The `eval-harness` provides the measurement foundation; 6 command-skills provide the user interface. Existing artifacts provide the data. No new infrastructure required.
