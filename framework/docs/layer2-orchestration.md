# Layer 2: Orchestration

## Why This Layer Matters

Layer 2 enables the AI to coordinate multiple specialized agents working together. Without it, every task runs in a single context -- one agent, one perspective, one thread of execution. This creates four problems that compound as project complexity grows.

### What Goes Wrong Without Orchestration

**Single-agent bottleneck.** Complex tasks exceed what a single context window can handle. A thorough code review needs security analysis, performance analysis, accessibility analysis, and spec compliance checking. Done sequentially in one context, the AI runs out of space or produces shallow analysis across all dimensions.

**No specialization.** A single agent must be generalist. It cannot be deeply expert in security while also being deeply expert in performance. Specialization requires separate contexts with focused prompts -- which requires orchestration to coordinate.

**Monolithic prompts.** Without decomposition, large tasks are described in a single enormous prompt. The AI tries to address everything at once, producing mediocre results across the board rather than excellent results in each area.

**No strategy for multi-step tasks.** Some work is inherently sequential (research before planning) or parallel (multiple independent reviews). Without orchestration patterns, every task is treated the same way -- a single pass in a single context.

### The Core Insight

Orchestration is not about running more agents. It is about running the *right* agents in the *right* pattern for the task. Fan-out for independent perspectives, pipeline for sequential dependencies, iterative refinement for quality improvement. The orchestrator skill routes tasks to patterns; agents execute within those patterns.

---

## What Must Be Considered

The framework defines five core concerns for Layer 2. Each asks a specific question that the implementation must answer.

### 1. Task Decomposition

**Question:** How to break complex work into agent-sized pieces?

Not every task needs orchestration. A simple bug fix runs in one context. But a feature implementation may need: research existing patterns, look up framework docs, analyze git history, then synthesize findings into a plan. Decomposition is the judgment call about when and how to split.

You need:
- Criteria for when to decompose vs. handle in a single context
- Guidelines for what constitutes an "agent-sized piece"
- Awareness that each decomposed piece adds coordination overhead

### 2. Agent Specialization

**Question:** What expertise does each agent need?

Each agent should do one thing well. A repo-analyst reads codebase structure. A clarity-checker flags ambiguous language. Specialization is expressed through the agent's prompt -- its Instructions section defines what it knows and how it reasons.

You need:
- A defined set of agent roles with clear boundaries
- A standard format for defining agent expertise (the AGENT.md format)
- Model tier selection appropriate to each agent's task complexity

### 3. Coordination Patterns

**Question:** Sequential, parallel, or iterative execution?

Three patterns cover the common cases:
- **Fan-Out:** Independent tasks run in parallel, results synthesized
- **Pipeline:** Sequential tasks where each depends on the previous output
- **Iterative Refinement:** Produce-validate-refine loops until quality criteria are met

You need:
- Clear criteria for selecting the right pattern
- Coordination agents that implement each pattern
- An orchestrator that routes tasks to patterns

### 4. Context Passing

**Question:** What information flows between agents?

Agents run in isolated contexts. They cannot see each other's work unless explicitly passed. Too little context and the agent produces irrelevant output. Too much context wastes the agent's token budget on unnecessary information.

You need:
- Input contracts that specify what each agent expects
- Output contracts that specify what each agent returns
- Guidelines for what to pass vs. what to let agents discover themselves

### 5. Result Synthesis

**Question:** How to combine outputs from multiple agents?

When multiple agents produce results, those results must be combined coherently. Simple concatenation works when results don't overlap. Synthesis is needed when results cover the same ground from different angles. Conflict resolution is needed when agents disagree.

You need:
- Synthesis strategies for different situations
- Priority rules when agents conflict (security over performance, spec compliance over style)
- Token budget awareness (synthesized results re-enter the parent context)

---

## The Scope Decision: 9 Agents, Not 21

The framework inventory defines 21 agents across 4 categories. This implementation includes 9 and explicitly defers 12 to later layers.

### Why Not All 21?

The Simplicity constitutional principle states: "Choose the simplest solution that works; no premature abstraction." Applied to agents:

**Agents are prompt files.** They have no automated tests. The only way to test an agent is to invoke it. An agent that cannot be invoked because its triggering workflow doesn't exist yet cannot be tested, refined, or validated.

**Stale agents are worse than missing agents.** An agent written today for a workflow that will be built in L4 embeds assumptions about how that workflow will work. By the time L4 is built, those assumptions may be wrong. The agent's prompt will reference tools, formats, or conventions that have evolved. Rebuilding it is more work than building it fresh.

**Build when consumers exist.** The 9 agents built now can all be invoked today. The 12 deferred agents need workflows or infrastructure from L3 and L4.

### Dependency Analysis

| Agent Group | Count | Dependency | Decision |
|-------------|-------|------------|----------|
| Research agents | 4 of 5 | None -- work on any codebase | **Built in L2** |
| Orchestration agents | 3 of 3 | None -- pattern infrastructure | **Built in L2** |
| Specification agents | 2 of 4 | None -- work on any document | **Built in L2** |
| `knowledge-searcher` | 1 | Needs L3 `knowledge/` directory | **Deferred to L3** |
| `consistency-validator`, `testability-reviewer` | 2 | Need L4 `/specify` workflow | **Deferred to L4** |
| 9 review agents | 9 | Need L4 `/review` command | **Deferred to L4** |

---

## How It Is Implemented with Claude Code Components

Layer 2 uses two Claude Code component types: Agents and Skills. Each was chosen deliberately based on what it needs to do.

### Component 1: Agent Prompt Files (AGENT.md)

**What they are:** Markdown files with YAML frontmatter in `agents/{category}/{agent-name}/AGENT.md` that define how a spawned sub-process should behave.

**What they contain:**
- YAML frontmatter: name, category, model tier, description (for routing)
- Purpose: single-sentence responsibility statement
- When to Spawn: trigger conditions
- Input Contract: what the agent expects to receive
- Instructions: the agent's behavior prompt
- Output Contract: exact format of returned results
- Model Justification: why this model tier

**Why this format:** Agents cannot ask clarifying questions -- they run in isolation and return a result. The Input/Output Contracts make expectations explicit. The format mirrors SKILL.md but with agent-specific fields (category, model, contracts).

**Why AGENT.md, not SKILL.md:** Naming distinguishes component types at a glance. An AGENT.md is spawned as a sub-process with its own context. A SKILL.md loads into the current context. Different loading behaviors warrant different file names.

**L2 concerns addressed:** Agent Specialization (each agent's Instructions define its expertise), Context Passing (Input/Output Contracts define what flows between agents)

### Component 2: Orchestrator Skill (SKILL.md)

**What it is:** An on-demand skill at `skills/orchestrator/SKILL.md` that routes tasks to the appropriate orchestration pattern and provides coordination guidance.

**What it contains:**
- Pattern Selection Guide (fan-out, pipeline, iterative with decision criteria)
- Agent Directory (all 9 agents listed with one-line descriptions)
- Context Passing Protocol (what to include, what to omit)
- Result Synthesis strategies (concatenation, judgment synthesis, conflict resolution)
- L1 Integration (pre-spawn context check, model selection references)

**L2 concerns addressed:** Task Decomposition (when and how to split), Coordination Patterns (which pattern for which task), Result Synthesis (how to combine agent outputs)

---

## The Three Orchestration Patterns

### Fan-Out (Parallel)

```
Primary ──┬──► Agent A ──┐
          ├──► Agent B ──┼──► Synthesize
          └──► Agent C ──┘
```

**Use when:** Tasks are independent and can run simultaneously.

**Concrete example in this project:** Before planning a new layer, spawn repo-analyst + best-practices-researcher + git-history-analyzer in parallel. Each investigates the codebase from a different angle. Results are synthesized into a comprehensive understanding.

**Key constraint:** No task can depend on another task's output. If task B needs task A's result, use Pipeline instead.

**Token budget note:** Each agent's result re-enters the parent context. A fan-out of 5 agents each returning ~2,000 tokens adds ~10,000 tokens to the parent. Check context budget before large fan-outs.

### Pipeline (Sequential)

```
Agent A ───► Agent B ───► Agent C
(Research)   (Analyze)    (Apply)
```

**Use when:** Each step depends on the previous step's output.

**Concrete example in this project:** Research codebase patterns (repo-analyst) → analyze which patterns apply to the new feature (best-practices-researcher, receiving repo-analyst output) → check the recommendation for clarity (clarity-checker, receiving the recommendation).

**Key constraint:** Each phase must complete before the next begins. A failure in any phase stops the pipeline.

### Iterative Refinement

```
Agent A ◄──► Agent B  (loop until satisfactory)
(Produce)    (Validate)
```

**Use when:** Output needs validation and improvement cycles.

**Concrete example in this project:** Draft a specification (any producing agent) → check completeness (completeness-auditor) → revise based on findings → re-check. Loop until the completeness auditor reports all required elements present.

**Key constraint:** Define a maximum iteration count (default: 3) to prevent infinite loops. Define clear exit criteria.

---

## L1-L2 Interaction

Layer 2 depends on Layer 1 in three specific ways.

### Token Budget Awareness

Spawned agents run in **isolated contexts** -- they do not consume the parent's token budget while working. However, their **results re-enter the parent context**. A fan-out of 5 agents each returning 2,000 tokens costs 10,000 tokens in the parent.

The orchestrator skill includes a pre-spawn context check: if the parent is above 60% utilization, warn before large fan-outs. This connects directly to the context-budget rule's threshold system.

### Model Selection

All 9 agents default to haiku, following the model-selection rule's guidance: "Use haiku unless the task explicitly requires deeper reasoning." The escalation heuristic also applies: if an agent's output quality is insufficient, re-run with sonnet.

This is a cost decision as much as a quality decision. Haiku agents are fast and cheap. For research and coordination tasks, they are more than sufficient.

### Output Conciseness as Budget Discipline

Agent Output Contracts specify structured, concise formats. This is not just good practice -- it is a token budget concern. Verbose agent outputs waste tokens when re-entering the parent context. The L1 principle of "prefer targeted reads over full file reads" extends to "prefer structured outputs over narrative essays."

---

## Agents Deferred to Later Layers

These 12 agents are defined in the framework inventory but deferred to the layers where their consumers exist.

### Deferred to Layer 3 (Memory)

| Agent | Purpose | Why Deferred |
|-------|---------|--------------|
| `knowledge-searcher` | Search knowledge base for past learnings | Needs `knowledge/` directory from L3. Without stored knowledge, this agent has nothing to search. |

### Deferred to Layer 4 (Execution)

| Agent | Purpose | Why Deferred |
|-------|---------|--------------|
| `consistency-validator` | Find contradictions in specs | Designed for `/specify` workflow's structured validation phase |
| `testability-reviewer` | Verify spec testability | Designed for `/specify` workflow's quality gate |
| `security-sentinel` | OWASP, auth, injection review | Designed for `/review` command's multi-agent review |
| `performance-oracle` | Core Web Vitals, bundle size | Designed for `/review` command's multi-agent review |
| `accessibility-guardian` | WCAG compliance | Designed for `/review` command's multi-agent review |
| `constitutional-checker` | Article compliance | Designed for `/review` command's multi-agent review |
| `spec-compliance-reviewer` | Requirements coverage | Designed for `/review` command's multi-agent review |
| `code-simplicity-reviewer` | Complexity reduction | Designed for `/review` command's multi-agent review |
| `architecture-strategist` | Design patterns review | Designed for `/review` command's multi-agent review |
| `data-integrity-guardian` | Validation, type safety | Designed for `/review` command's multi-agent review |
| `pattern-recognition-specialist` | Anti-pattern detection | Designed for `/review` command's multi-agent review |

---

## Why These Components, Not Others

### Why Agents for Specialized Tasks, Not Skills

Skills load into the current context and share the token budget. Agents run in isolated contexts. When running 3-5 analyses in parallel, loading all that expertise into one context would exhaust it. Agents get their own context windows, enabling true parallelism without budget conflicts.

### Why a Skill for the Orchestrator, Not a Rule

The orchestrator provides on-demand routing logic -- it is needed only when multi-agent coordination is required. Making it a rule would load orchestration guidance in every session, including sessions that never spawn agents. As a skill, it loads only when relevant.

### Why a Skill for the Orchestrator, Not an Agent

The orchestrator needs to see the parent context to make routing decisions -- what task is being worked on, what context budget is available, what agents are relevant. An agent running in isolation cannot observe the parent context it needs to reason about.

### Why Not Commands for L2

Commands are user-invoked workflows (like `/review` or `/specify`). L2 is infrastructure -- patterns and agents that commands will use in L4. Building commands before the workflow logic (L4) exists would create orphaned entry points.

### Why Not Hooks for L2

Hooks fire on system events (SessionStart, PreCompact). Agent orchestration is triggered by task characteristics, not system events. The decision to fan-out or pipeline is made during work, not at session start.

---

## Concern-to-Component Mapping

| L2 Concern | Primary Component | Secondary Component | Rationale |
|------------|-------------------|--------------------|-----------|
| Task Decomposition | `skills/orchestrator/SKILL.md` | -- | Orchestrator provides decomposition guidance and pattern selection |
| Agent Specialization | `agents/{category}/{name}/AGENT.md` | -- | Each agent's Instructions section defines its expertise |
| Coordination Patterns | `agents/orchestration/*/AGENT.md` | `skills/orchestrator/SKILL.md` | Pattern agents implement coordination; skill routes to them |
| Context Passing | `agents/*/AGENT.md` (Input/Output Contracts) | `skills/orchestrator/SKILL.md` | Contracts define flows; skill provides protocol guidance |
| Result Synthesis | `skills/orchestrator/SKILL.md` | `agents/orchestration/fan-out-coordinator/AGENT.md` | Skill defines strategies; fan-out agent implements synthesis |

### The Key Architectural Insight

L2 follows the same design principle as L1: keep the always-present components minimal and push detailed logic into on-demand components. The orchestrator skill loads only when multi-agent work is needed. Individual agent prompts load only when that agent is spawned. No tokens are wasted on orchestration infrastructure when working on single-context tasks.

The same "smoke detector vs. fire inspector" pattern from L1 applies: L1's model-selection rule (always-on, small) sets the default for agent model tiers. L2's orchestrator skill (on-demand, detailed) provides the full routing logic when it is needed.
