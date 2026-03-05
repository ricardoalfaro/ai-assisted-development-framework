# Layer 1: Context Management

## Why This Layer Matters

Layer 1 is the foundation of the entire 7-Layer Architecture. Every other layer -- orchestration, memory, execution, integration, compounding, measurement -- depends on the AI having the right information at the right time. If Layer 1 fails, all other layers underperform.

### What Goes Wrong Without Context Management

**Context exhaustion mid-task.** AI context windows are finite (100K-200K tokens). Without monitoring, the AI runs out of context halfway through a complex implementation. Work is lost or degraded. The AI starts forgetting earlier instructions, producing inconsistent output, or failing silently.

**Inconsistent behavior across sessions.** Without rules about what context to load, each session starts differently. The AI may or may not know about project conventions, may or may not use the right model for the task. One session follows your coding standards; the next ignores them entirely.

**Wasted tokens on irrelevant information.** Loading everything "just in case" fills the context window with noise. Signal-to-noise ratio drops, and the AI's outputs degrade. A single MCP (like GitHub at ~26K tokens) can consume 13-26% of available context before the user says anything.

**No awareness of degradation.** The AI does not know when its own context is getting stale or overloaded. It continues generating output with diminishing quality, and the user has no warning. By the time the problem is visible, significant work may need to be redone.

**Expensive redundancy.** Without domain expertise skills, every question triggers a web search costing 5,000-15,000 tokens. The same information is re-fetched session after session. Skills cost 500-2,000 tokens and are reusable -- a 3-10x efficiency gain.

### The Core Insight

Context is not just "what the AI knows." It is the single most constrained resource in AI-assisted development. Managing it well is the difference between an AI that compounds value over time and one that repeatedly starts from zero.

---

## What Must Be Considered

The framework defines five core concerns for Layer 1. Each asks a specific question that the implementation must answer.

### 1. Token Budget

**Question:** How much context is available? How much is used?

AI context windows (100K-200K tokens) seem large but fill quickly. A single GitHub MCP consumes ~26K tokens just for tool definitions. Add CLAUDE.md, rules, a couple of skills, conversation history, and file contents -- you can reach 50% utilization before meaningful work begins.

You need:
- Awareness of current utilization at all times
- Thresholds that trigger specific actions (warn at 75%, save at 85%)
- Reference data on what each component costs in tokens
- Rules that prevent wasteful operations (loading entire codebases, enabling all MCPs)

### 2. Context Injection

**Question:** What knowledge should always be present?

Some information must be available from the very first message of every session: project identity, conventions, available tools, core principles. Without it, the AI doesn't know what project it's working on or what standards to follow.

You need:
- A mechanism for auto-loading project context at session start
- A clear boundary between "always present" and "load on demand"
- Discipline about what goes into the always-present context (every token is consumed in every session)

### 3. Dynamic Loading

**Question:** What knowledge should load on-demand?

Not everything belongs in the always-present context. Domain expertise, detailed optimization strategies, reference tables -- these should load only when relevant. Loading everything wastes tokens; loading nothing leaves the AI uninformed.

You need:
- A mechanism for loading knowledge only when needed
- Clear triggers for when to load (auto-detection and manual invocation)
- A strategy for building domain expertise over time rather than re-searching every session

### 4. Context Optimization

**Question:** When to compact, summarize, or clear?

As conversations grow, older context becomes less relevant. But compaction loses information. You need strategies for preserving important state before compaction, and for decomposing large tasks to avoid hitting context limits in the first place.

You need:
- Strategies for what to save before compaction
- Heuristics for when compaction is necessary vs. premature
- Techniques for decomposing large tasks into context-friendly units
- Guidance on knowledge-first search (skills before web search)

### 5. Model Selection

**Question:** Which model for which task?

Using Opus (expensive, slow, deep reasoning) for file exploration is wasteful. Using Haiku (cheap, fast, shallow) for security analysis is dangerous. Matching model capability to task complexity is both a cost concern and a quality concern.

You need:
- Clear definitions of what each model tier is good at
- Defaults for common operations (especially spawned agents)
- An escalation path when a lower-tier model proves insufficient

---

## How It Is Implemented with Claude Code Components

Claude Code provides several component types, each with different loading behavior. Layer 1 uses four of them, chosen deliberately based on *when* each piece of context needs to be active.

### Component 1: CLAUDE.md (Auto-Loaded Context File)

**What it is:** A markdown file at the project root that Claude reads automatically at the start of every session, before the user says anything.

**What it contains in this implementation:**
- Project overview (what this project is, current state)
- Architecture summary (7-layer table for orientation)
- Available skills and commands (grows as layers are added)
- Conventions (file naming, directory purposes)
- Constitutional summary (4 core principles, awareness-level only)
- Context awareness reminders (threshold references)
- Meta-rules (keep under 200 lines, link don't embed)

**L1 concern addressed:** Context Injection -- "What knowledge should always be present?"

**How it works:** Claude Code loads CLAUDE.md into context at session start. It becomes part of the system prompt that shapes all subsequent behavior. The file is always present, so it must be lean. Every token in CLAUDE.md is consumed in every session.

### Component 2: Rules (Always-Active Behavioral Constraints)

**What they are:** Markdown files in `.claude/rules/` that Claude follows automatically in every session, without being asked.

**Two rule files in this implementation:**

**`.claude/rules/context-budget.md`** -- Defines utilization thresholds and behavioral requirements:
- Always: check budget before large operations, prefer skills over web search
- At 75%: warn user, suggest checkpoint, audit loaded components
- At 85%: save state immediately, compact after saving
- Never: load entire codebases, enable all MCPs simultaneously
- Includes token overhead reference tables

**`.claude/rules/model-selection.md`** -- Defines which model tier to use for which task type:
- Haiku: exploration, search, simple reads, spawned agents (default)
- Sonnet: standard implementation, code review, balanced tasks
- Opus: architecture, security, ambiguous requirements
- Escalation heuristic: start lowest cost, escalate if quality insufficient

**L1 concerns addressed:** Token Budget and Model Selection

**How they work:** Rules are loaded at session start and enforced throughout the entire session. They are always-active directives -- Claude follows them automatically without the user needing to ask. They are kept short and focused because they consume context in every session.

### Component 3: Skill (On-Demand Expertise)

**What it is:** A markdown file with YAML frontmatter in `skills/context-manager/SKILL.md` that loads when Claude detects a matching situation or when the user invokes it.

**What it contains in this implementation:**
- Activation triggers (context pressure, user questions, before large operations)
- Heuristic approach for estimating context utilization
- Component overhead reference table (token costs per type)
- MCP overhead reference table (specific MCP costs)
- Five ordered optimization strategies (audit, compact, decompose, knowledge-first, file optimization)
- Model tier quick reference

**L1 concerns addressed:** Context Optimization and Dynamic Loading

**How it works:** The skill loads only when needed -- when Claude detects context pressure, when the user asks about context, or before large operations. This is more efficient than keeping 90+ lines of optimization guidance in always-active context. The skill itself demonstrates the dynamic loading pattern it teaches.

### Component 4: Plugin Manifest

**What it is:** A JSON file at `.claude-plugin/plugin.json` that declares this as a Claude Code plugin.

**What it contains:** Plugin name, version (0.1.0), and description.

**How it works:** The manifest establishes this as a distributable, versioned unit. Claude Code reads it to discover the plugin and its components. As layers 2-7 are added, the version increments.

---

## Why These Components, Not Others

### CLAUDE.md vs. a Rule for Project Context

CLAUDE.md is the conventional location for project-level context in Claude Code. It is purpose-built for the "always-present knowledge" use case. Using a rule for project overview would work technically but breaks conventions -- rules are for behavioral constraints ("do X, don't do Y"), not for project identity and structure. Mixing them confuses the intent of each component type.

### Rules vs. Skills for Budget and Model Constraints

A skill only loads when invoked (by the user or by Claude detecting relevance). But budget awareness must be active *before* any operation, including the operation that might trigger skill loading. If the budget rule were a skill, Claude could overload context before the skill ever loads to warn about it.

Rules are always in context, so they can prevent overload before it starts. The tradeoff is that rules consume tokens in every session -- but these rules are short (~40 lines each), making the cost negligible.

### Skill vs. Rule for Context Optimization

Optimization strategies are detailed, situational, and lengthy (~90 lines). Making them a rule would permanently consume those tokens in every session, even when context is not under pressure. As a skill, the strategies load only when needed -- which is exactly when context pressure is highest, making the tradeoff doubly valuable.

The rule sets the alarm. The skill provides the response plan.

### Why NOT Commands for L1

Commands require the user to type a slash command explicitly. L1 is about *background awareness* that operates automatically. If the user had to type `/be-context-aware` before every operation, the system would fail the moment they forgot. Rules and auto-triggered skills handle this silently.

### Why NOT Hooks for L1

Hooks fire on system events (SessionStart, PreCompact, Stop). L1 doesn't need event-triggered automation -- it needs always-active constraints (rules) and on-demand analysis (skill). Hooks are used in Layer 3 (Memory) for persisting state on session events.

### Why NOT Agents for L1

Agents are sub-processes that run in isolation. Context monitoring needs to see the main conversation's state -- how much context is loaded, what skills are active, what the conversation history looks like. An agent running in a separate context cannot observe the parent context it's supposed to monitor.

### Why NOT MCPs for L1

MCPs connect to external tools and services. L1 doesn't connect to anything external -- it *manages* the internal context window. In fact, L1 tracks MCP token costs as part of its budget monitoring. MCPs are used in Layer 5 (Integration).

---

## Concern-to-Component Mapping

| L1 Concern | Primary Component | Secondary Component | Rationale |
|------------|-------------------|--------------------|-----------|
| Token Budget | `.claude/rules/context-budget.md` | `skills/context-manager/SKILL.md` | Rule sets always-on thresholds; skill provides detailed optimization when thresholds are hit |
| Context Injection | `CLAUDE.md` | -- | Only component guaranteed present from first message |
| Dynamic Loading | `skills/context-manager/SKILL.md` | -- | Demonstrates dynamic loading by being dynamically loaded itself |
| Context Optimization | `skills/context-manager/SKILL.md` | `.claude/rules/context-budget.md` | Skill provides strategies; rule triggers awareness of when to use them |
| Model Selection | `.claude/rules/model-selection.md` | `skills/context-manager/SKILL.md` | Rule provides always-on heuristics; skill references them during optimization |

### The Key Architectural Insight

The always-active components (CLAUDE.md, rules) are kept deliberately small and focused. They establish awareness and thresholds. The on-demand component (skill) carries the detailed strategies and reference data. This split is itself an application of L1 principles -- managing the context budget of L1's own infrastructure.

The smoke detector (rule) is always on, small, and cheap. The fire inspector (skill) is called only when there's a problem, is thorough, and justifies its token cost by the situation that triggered it.
