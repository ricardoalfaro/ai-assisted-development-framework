# Layer 3: Memory & Persistence

## Why This Layer Matters

Layer 3 enables the AI to remember -- across compactions and across sessions. Without it, every context compaction destroys information, every new session starts from scratch, and problems that were already solved get solved again.

### What Goes Wrong Without Memory

**Information loss on compaction.** Claude Code automatically compacts context when the window fills. Compaction summarizes the conversation, but the summary loses details: specific decisions, file paths, partially completed work. After compaction, the AI may repeat work or make contradictory decisions.

**No session continuity.** Each session starts with zero working knowledge of what happened before. If you worked for two hours yesterday, today's session has no memory of the decisions made, the files modified, or the approach taken.

**Solved problems get re-solved.** Without persistent knowledge, the same bug fix gets researched from scratch every time it recurs. The same architectural decision gets re-debated. The same patterns get re-discovered.

**No rollback capability.** When an operation fails partway through, there is no saved state to return to. Recovery requires manually piecing together what was done and undoing it.

### The Core Insight

Memory has two tiers with different lifetimes and audiences:

1. **Session memory** (`.claude/memory/`) -- local, temporary, for one developer's session continuity. Checkpoints, session summaries, in-progress learnings. Gitignored.
2. **Project knowledge** (`knowledge/`) -- committed, permanent, for the entire team. Patterns, fixes, decisions, anti-patterns. Shared via git.

L3 builds the infrastructure for both tiers. L6 (Compounding) will add the intelligence -- reflection loops, learning extraction, automatic knowledge creation.

---

## What Must Be Considered

The framework defines five core concerns for Layer 3. Each asks a specific question that the implementation must answer.

### 1. Session State

**Question:** What state needs to survive context compaction?

When compaction occurs, the current task, recent decisions, and file modification history are at risk. The pre-compact hook captures this state to a checkpoint. The session-memory skill provides manual checkpointing for moments the user considers important.

### 2. Cross-Session Memory

**Question:** What should persist between sessions?

The session summary (`.claude/memory/session-summary.md`) carries the essential state: what was being worked on, what decisions were made, what remains to be done. The session-start hook loads this at startup so the AI has continuity.

### 3. Knowledge Persistence

**Question:** How to capture learnings permanently?

The `knowledge/` directory provides the storage structure. Entries follow templates defined in `appendix/knowledge-templates.md`: patterns, fixes, decisions, anti-patterns, domain expertise. The `knowledge-searcher` agent retrieves them. Population of knowledge entries happens in L6 through the `/compound` workflow.

### 4. Checkpoints

**Question:** How to save/restore work-in-progress?

Checkpoints are JSON files in `.claude/memory/checkpoints/`. They capture task state at a specific moment. Created manually (via session-memory skill) or automatically (via pre-compact hook). Checkpoint restore (the `/rewind` command) is deferred to L4.

### 5. Team Memory

**Question:** How to share knowledge across developers?

The `knowledge/` directory is committed to git. When one developer captures a pattern or fix, all developers benefit. The `knowledge-searcher` agent makes these entries findable. Full team memory workflows (reflection, automatic capture) are deferred to L6.

---

## The Scope Decision: 5 Components, Not 8

The framework lists 8 components for L3. After dependency analysis, 5 are built now and 3 are deferred.

### Why Not All 8?

The same Simplicity principle from L2 applies: build what can be tested now, defer what cannot.

- Skills are immediately invokable -- a user can say "create a checkpoint" today
- Hooks fire on real events (session start, pre-compact) -- testable in every session
- The `knowledge-searcher` agent can be spawned once the knowledge directory exists
- Commands (`/checkpoint`, `/rewind`, `/abort`) need the command infrastructure from L4
- The `session-end-persist` hook does learning extraction, which is an L6 (Compounding) concern

### Dependency Analysis

| Component | Count | Dependency | Decision |
|-----------|-------|------------|----------|
| `session-memory` skill | 1 | None -- works with file system | **Built in L3** |
| `error-recovery` skill | 1 | None -- advisory, immediately useful | **Built in L3** |
| `session-start-memory` hook | 1 | None -- fires on SessionStart event | **Built in L3** |
| `pre-compact-save` hook | 1 | None -- fires on PreCompact event | **Built in L3** |
| `knowledge-searcher` agent | 1 | Needs `knowledge/` directory (created in L3) | **Built in L3** |
| `/checkpoint`, `/rewind`, `/abort` | 3 | Need L4 command infrastructure | **Deferred to L4** |
| `session-end-persist` hook | 1 | Conceptually L6 (learning extraction) | **Deferred to L6** |

---

## How It Is Implemented with Claude Code Components

Layer 3 introduces two new component types to the plugin: **Hooks** and **Directories**. It also adds Skills and an Agent, following established L1/L2 patterns.

### Component 1: Skills (session-memory, error-recovery)

**What they are:** On-demand expertise files at `skills/{name}/SKILL.md`, following the L1 `context-manager` pattern.

**session-memory** provides checkpoint operations (create, list, describe) and session summary management (save, load, update). It documents the checkpoint JSON schema and session summary markdown format so hooks and future commands use consistent structures.

**error-recovery** provides failure analysis (identify what failed, determine scope, check for checkpoints) and recovery strategies ordered by severity (retry, partial rollback, checkpoint restore, graceful abort). Its abort protocol will be wrapped by the `/abort` command in L4.

**Why skills, not commands:** Skills are invokable today. Commands need the L4 command registration infrastructure. Following the L2 precedent: build the expertise now, wrap it in commands later.

### Component 2: Hooks (session-start, pre-compact)

**What they are:** Shell scripts triggered by Claude Code events, defined in `.claude/settings.json` and implemented in `.claude/hooks/`.

**session-start-memory** fires on `SessionStart`. It reads `.claude/memory/session-summary.md` and injects the previous session's state into Claude's context via the `additionalContext` JSON output field.

**pre-compact-save** fires on `PreCompact`. It saves a checkpoint to `.claude/memory/checkpoints/` and updates the session summary before compaction occurs.

**Why hooks, not skills:** These must fire automatically on system events. A skill requires invocation (by the user or by model detection). Compaction can happen at any time -- the pre-compact save must be automatic, not dependent on the AI remembering to activate a skill.

### Component 3: Agent (knowledge-searcher)

**What it is:** The 5th research agent at `agents/research/knowledge-searcher/AGENT.md`, completing the set deferred from L2.

**Why now:** L2 explicitly deferred this agent because it "needs `knowledge/` directory." L3 creates that directory. The dependency is satisfied.

**How it works:** Reads `knowledge/index.md`, searches category directories with keyword matching, reads matching entries, returns structured results ranked by relevance. Handles empty knowledge base gracefully.

### Component 4: Directory Scaffolding

**`.claude/memory/`** -- local, gitignored session state:
- `checkpoints/` -- checkpoint JSON files
- `session-summary.md` -- current session state summary
- `learnings/` -- staging area for session learnings (promoted to `knowledge/` in L6)

**`knowledge/`** -- committed, shared project knowledge:
- `index.md` -- entry point and catalog for knowledge-searcher
- `patterns/`, `fixes/`, `decisions/`, `anti-patterns/`, `expertise/` -- category directories

---

## What the Hooks Do

### Session Start Hook

```
Session begins → hook fires → reads session-summary.md → injects into context
```

**Input:** JSON on stdin with `session_id`, `cwd`, event source.

**Behavior:**
1. Locate `.claude/memory/session-summary.md` in the project directory
2. If the file does not exist or contains only the initial template, exit silently
3. If it has real content, output JSON with `additionalContext` containing the summary
4. Claude sees the previous session's state in its initial context

**Design choice:** The hook injects the summary as additional context rather than just setting an environment variable. This puts the information directly where Claude can use it without requiring a skill to load and read a file.

### Pre-Compact Save Hook

```
Compaction triggered → hook fires → saves checkpoint → updates summary → compaction proceeds
```

**Input:** JSON on stdin with `session_id`, `cwd`, `transcript_path`, trigger type.

**Behavior:**
1. Create `.claude/memory/checkpoints/` if it does not exist
2. Write a checkpoint JSON file with timestamp-based filename
3. Update `.claude/memory/session-summary.md` with a compaction note and checkpoint reference
4. Exit 0 to allow compaction to proceed

**Design choice:** The hook creates a "thin" checkpoint with metadata rather than extracting full conversation content. The transcript path is recorded for reference, but duplicating the transcript would be expensive and fragile. The checkpoint provides enough context to resume manually; full automated restore is deferred to L4's `/rewind` command.

---

## Memory vs Knowledge

This distinction is fundamental to L3's architecture.

| | Memory (`.claude/memory/`) | Knowledge (`knowledge/`) |
|---|---|---|
| **Scope** | One developer's sessions | Entire team |
| **Lifetime** | Ephemeral (until deleted) | Permanent |
| **Git status** | Gitignored | Committed |
| **Content** | Session state, checkpoints | Patterns, fixes, decisions |
| **Created by** | Hooks (automatic), skills (manual) | `/compound` workflow (L6) |
| **Searched by** | Session-memory skill | Knowledge-searcher agent |
| **Purpose** | Session continuity | Institutional learning |

Memory is individual. Knowledge is collective. Memory is consumed by the next session. Knowledge compounds across the project's lifetime.

---

## L1-L3 Interaction

### Context Budget Integration

The session-start hook injects ~200-500 tokens of previous session summary into the context at startup. This is within the overhead budget of a small rule file (see context-budget rule's overhead table). The session-memory skill's checkpoint operations cost ~500-1,000 tokens -- also well within budget.

The connection is direct: the context-budget rule's 75% threshold says "suggest a checkpoint." The session-memory skill is what creates that checkpoint. The rule is the smoke detector; the skill is the fire extinguisher.

At 85%, the rule says "save state immediately." The session-memory skill provides the save mechanism. The pre-compact hook provides the automatic fallback if the AI does not save manually before compaction is triggered.

### Model Selection

The knowledge-searcher agent uses haiku, following the model-selection rule's default for research agents. All L3 components are lightweight -- no deep reasoning required for file reads, JSON writes, or keyword matching.

---

## L2-L3 Interaction

### Knowledge Searcher in Orchestration

The knowledge-searcher agent is now available in the orchestrator's agent directory. It can be included in fan-out research patterns:

```
Primary ──┬──► repo-analyst ──────────┐
          ├──► best-practices-researcher ──┼──► Synthesize
          ├──► knowledge-searcher ─────┘
```

Before planning a new feature, spawn all three in parallel: analyze the current codebase, find implementation patterns, and check the knowledge base for prior art. The knowledge-searcher adds institutional memory to research phases.

### Error Recovery in Orchestration

The error-recovery skill integrates with L2's orchestration failure handling:

- **Fan-Out:** When one agent fails, the error-recovery skill helps assess whether the missing result is critical or if synthesis can proceed without it.
- **Pipeline:** When a phase fails, the skill helps determine whether to retry, skip, or abort.
- **Iterative:** When the loop stalls at max iterations, the skill helps decide if the best-so-far result is usable.

---

## Components Deferred to Later Layers

### Deferred to Layer 4 (Execution)

| Component | Purpose | Why Deferred |
|-----------|---------|--------------|
| `/checkpoint` command | User-invoked checkpoint creation | Commands are L4 component type. L3 builds the skill; L4 wraps it. |
| `/rewind` command | Restore state from checkpoint | Commands are L4. Also needs file restore logic beyond description. |
| `/abort` command | Graceful workflow termination | Commands are L4. L3's error-recovery skill defines the abort protocol. |

### Deferred to Layer 6 (Compounding)

| Component | Purpose | Why Deferred |
|-----------|---------|--------------|
| `session-end-persist` hook | Extract learnings when session ends | Learning extraction is a Compounding concern, not a Memory concern. L3 stores; L6 learns. |
| Knowledge population | Create entries in `knowledge/` | The `/compound` workflow and reflection loops are L6 capabilities. L3 provides the directory; L6 fills it. |

---

## Why These Components, Not Others

### Why Skills for Checkpoint Logic, Not Rules

Checkpoint operations are on-demand, not always-active. Making them rules would waste tokens in every session that does not need checkpoints. The context-budget rule already provides always-on awareness ("suggest a checkpoint at 75%"); the skill provides the detailed logic when needed.

### Why Hooks for Automatic Saves, Not Skills

Skills require invocation. Compaction can happen at any time, often without warning. A hook guarantees the save happens because it fires on the system event itself. The pre-compact hook does not depend on the AI remembering to activate a skill.

### Why an Agent for Knowledge Search, Not a Skill

Knowledge search runs in isolation (reading files, matching keywords, ranking results). It does not need the parent context. As an agent, it gets its own context window, can be spawned in parallel with other research agents, and follows the established L2 pattern for research tasks.

### Why Two Directories, Not One

Session state (`.claude/memory/`) and project knowledge (`knowledge/`) have different lifetimes, audiences, and git status. Combining them would either expose ephemeral session data to the team or gitignore permanent knowledge. The two-tier design matches the two memory scopes.

### Why Not a Database

Files in directories are simpler than a database. They can be read with standard tools, searched with grep, versioned with git, and inspected by humans. For the scale of knowledge this framework manages (dozens to hundreds of entries), file-based storage is sufficient. A database adds complexity without corresponding benefit.

---

## Concern-to-Component Mapping

| L3 Concern | Primary Component | Secondary Component | Rationale |
|------------|-------------------|--------------------|-----------|
| Session State | `pre-compact-save` hook | `session-memory` skill | Hook saves automatically; skill provides manual saves |
| Cross-Session Memory | `session-start-memory` hook | `session-memory` skill | Hook loads at startup; skill manages the summary |
| Knowledge Persistence | `knowledge/` directory + `knowledge-searcher` agent | -- | Directory stores; agent retrieves; content added in L6 |
| Checkpoints | `session-memory` skill | `pre-compact-save` hook | Skill creates/lists/describes; hook creates auto-checkpoints |
| Team Memory | `knowledge/` directory (git-shared) | -- | Committed to git, shared via pull. Full workflows in L6. |

### The Key Architectural Insight

L3 follows the same principle as L1 and L2: keep always-present components minimal and push detailed logic into on-demand components. The hooks are tiny scripts (~30-50 lines) that fire automatically. The skills provide detailed guidance only when needed. The knowledge directory exists but is empty until L6 adds the intelligence to populate it.

The "build infrastructure now, add intelligence later" pattern is deliberate. L3 provides the plumbing (where to store, how to save, how to load). L6 provides the wisdom (what to save, when to promote learnings, how to extract patterns from experience).
