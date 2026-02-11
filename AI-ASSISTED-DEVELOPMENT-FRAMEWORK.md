# AI-Assisted Development Framework

## The 7-Layer Architecture for Building AI-Powered Engineering Environments

---

## Introduction

This framework provides a structured approach to building AI-assisted development environments. Whether you're using Claude Code, Codex CLI, Gemini CLI, Qwen CLI, or local models via Ollama, the underlying principles remain the same.

**The core insight:** AI coding assistants are powerful but stateless. Without deliberate architecture, each session starts from zero, mistakes repeat, and context is wasted. This framework transforms AI tools from stateless assistants into **compounding engineering systems** where each unit of work makes subsequent work easier.

### Who This Framework Is For

- **Engineering teams** building AI-augmented development workflows
- **Individual developers** wanting to maximize AI assistant effectiveness
- **Platform engineers** designing AI-assisted development infrastructure
- **Tool builders** creating AI coding products

### How to Use This Document

1. **Chapter 1:** Understand the conceptual framework (tool-agnostic)
2. **Chapter 2:** Implement with Claude Code (if using Claude Code)
3. **Chapter 3:** Implement with other tools (Codex, Gemini, Qwen, Ollama)
4. **Appendix:** Reference concrete examples (separate documents)

---

# Chapter 1: The 7-Layer Architecture

## 1.1 Design Philosophy

### The Problem with Stateless AI Assistants

AI coding assistants suffer from three fundamental limitations:

1. **Context Amnesia:** Each session starts fresh. Yesterday's learnings are gone.
2. **Context Limits:** Finite token windows (100K-200K) get exhausted on large codebases.
3. **No Quality Governance:** Without guardrails, AI can produce inconsistent, unsafe, or off-spec code.

### The Solution: Layered Infrastructure

Instead of treating AI assistants as simple chat interfaces, we architect them as **layered systems** where each layer addresses a specific concern:

```
┌─────────────────────────────────────────────────────────────────────┐
│                    7-LAYER ARCHITECTURE                              │
│                                                                      │
│   These are INFRASTRUCTURE LAYERS, not workflow steps.              │
│   All layers operate simultaneously during development.              │
│                                                                      │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  L7: MEASUREMENT      - Track, evaluate, optimize            │   │
│  ├──────────────────────────────────────────────────────────────┤   │
│  │  L6: COMPOUNDING      - Learn from work, improve over time   │   │
│  ├──────────────────────────────────────────────────────────────┤   │
│  │  L5: INTEGRATION      - Connect to external tools/services   │   │
│  ├──────────────────────────────────────────────────────────────┤   │
│  │  L4: EXECUTION        - Govern how work gets done            │   │
│  ├──────────────────────────────────────────────────────────────┤   │
│  │  L3: MEMORY           - Persist state across sessions        │   │
│  ├──────────────────────────────────────────────────────────────┤   │
│  │  L2: ORCHESTRATION    - Coordinate multiple agents/tasks     │   │
│  ├──────────────────────────────────────────────────────────────┤   │
│  │  L1: CONTEXT          - Manage what AI knows at any moment   │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

### Key Principle: Infrastructure, Not Workflow

**Critical distinction:** These layers are not sequential workflow steps. They are **parallel infrastructure concerns** that operate simultaneously:

- While executing code (L4), you're managing context (L1)
- While orchestrating agents (L2), you're persisting memory (L3)
- While integrating tools (L5), you're measuring effectiveness (L7)

Think of them like the OSI network model—each layer has a specific responsibility, and they work together to enable the whole system.

---

## 1.2 The 7 Layers Explained

### Layer 1: Context Management

**Purpose:** Control what the AI knows at any moment.

**Why It Matters:**
- AI context windows are finite (100K-200K tokens)
- Overloading context degrades performance
- Irrelevant context wastes tokens and confuses the model
- Strategic context injection improves output quality

**Core Concerns:**
| Concern | Question to Address |
|---------|---------------------|
| Token Budget | How much context is available? How much is used? |
| Context Injection | What knowledge should always be present? |
| Dynamic Loading | What knowledge should load on-demand? |
| Context Optimization | When to compact, summarize, or clear? |
| Model Selection | Which model for which task? (cost/capability tradeoff) |

**Implementation Patterns:**
- **Foundation Files:** Automatically loaded context (project rules, conventions)
- **Domain Expertise:** On-demand loaded knowledge (language patterns, framework docs)
- **Context Monitoring:** Track utilization, warn at thresholds
- **Tiered Models:** Use smaller models for exploration, larger for complex reasoning

**Without This Layer:**
- Context exhaustion mid-task
- Inconsistent AI behavior
- Wasted tokens on irrelevant information
- No awareness of when context is degrading

---

### Layer 2: Orchestration

**Purpose:** Coordinate multiple agents or tasks working together.

**Why It Matters:**
- Complex tasks exceed single-agent capability
- Parallel execution improves throughput
- Specialized agents outperform generalists
- Context isolation prevents cross-contamination

**Core Concerns:**
| Concern | Question to Address |
|---------|---------------------|
| Task Decomposition | How to break complex work into agent-sized pieces? |
| Agent Specialization | What expertise does each agent need? |
| Coordination Patterns | Sequential, parallel, or iterative execution? |
| Context Passing | What information flows between agents? |
| Result Synthesis | How to combine outputs from multiple agents? |

**Orchestration Patterns:**

```
PATTERN 1: Fan-Out (Parallel)
┌─────────┐
│ Primary │──┬──► Agent A ──┐
│  Agent  │  ├──► Agent B ──┼──► Synthesize
│         │  └──► Agent C ──┘
└─────────┘
Use when: Tasks are independent (e.g., multi-reviewer code review)

PATTERN 2: Pipeline (Sequential)
┌─────────┐    ┌─────────┐    ┌─────────┐
│ Agent A │───►│ Agent B │───►│ Agent C │
│ (Research)   │ (Design) │    │ (Implement)
└─────────┘    └─────────┘    └─────────┘
Use when: Each step depends on previous output

PATTERN 3: Iterative Refinement
┌─────────┐    ┌─────────┐
│ Agent A │◄──►│ Agent B │  (loop until satisfactory)
└─────────┘    └─────────┘
Use when: Output needs validation/improvement cycles
```

**Agent Categories:**
- **Research Agents:** Gather information, find patterns, read documentation
- **Specialist Agents:** Deep expertise in specific domains
- **Review Agents:** Validate work against criteria
- **Orchestrator Agents:** Coordinate other agents

**Without This Layer:**
- Single-threaded execution bottlenecks
- Monolithic prompts that exceed context
- No specialization = mediocre results across all domains
- No strategy for complex multi-step tasks

---

### Layer 3: Memory & Persistence

**Purpose:** Maintain state and learnings across sessions.

**Why It Matters:**
- AI sessions are ephemeral by default
- Context compaction loses information
- Valuable learnings disappear when session ends
- Teams need shared knowledge, not just individual sessions

**Core Concerns:**
| Concern | Question to Address |
|---------|---------------------|
| Session State | What state needs to survive context compaction? |
| Cross-Session Memory | What should persist between sessions? |
| Checkpoints | How to save/restore work-in-progress? |
| Knowledge Persistence | How to capture learnings permanently? |
| Team Memory | How to share knowledge across developers? |

**Memory Types:**

| Memory Type | Scope | Lifetime | Example |
|-------------|-------|----------|---------|
| Working Memory | Current task | Until task complete | Current file edits |
| Session Memory | Current session | Until session ends | Conversation context |
| Checkpoint Memory | Explicit save | Until deleted | Named snapshots |
| Project Memory | Project-wide | Permanent | Patterns, decisions |
| Team Memory | Organization | Permanent | Shared knowledge base |

**Implementation Patterns:**
- **Auto-Checkpoints:** Save state at key moments (before risky operations)
- **Session Summaries:** Compress session learnings before end
- **Knowledge Extraction:** Convert solved problems to searchable entries
- **Memory Hooks:** Trigger saves on specific events

**Without This Layer:**
- Every session starts from zero
- Solved problems get re-solved
- No institutional knowledge accumulation
- Context compaction loses critical state

---

### Layer 4: Execution

**Purpose:** Define and govern how work gets done.

**Why It Matters:**
- Unstructured AI work produces inconsistent results
- Quality requires explicit gates and checkpoints
- Specifications prevent scope creep and miscommunication
- Workflows ensure nothing is skipped

**Core Concerns:**
| Concern | Question to Address |
|---------|---------------------|
| Workflow Definition | What phases does work go through? |
| Quality Gates | What must be true before proceeding? |
| Artifact Standards | What outputs does each phase produce? |
| Validation | How to verify work meets requirements? |
| Constitutional Compliance | Does work align with project principles? |

**Workflow Governance Model:**

```
┌─────────────────────────────────────────────────────────────────┐
│                    EXECUTION WORKFLOW                            │
│                                                                  │
│  ┌─────────┐   Gate   ┌─────────┐   Gate   ┌─────────┐         │
│  │ SPECIFY │─────────►│  PLAN   │─────────►│  WORK   │         │
│  │         │          │         │          │         │         │
│  │ What/Why│          │   How   │          │ Execute │         │
│  └─────────┘          └─────────┘          └─────────┘         │
│       │                    │                    │               │
│       ▼                    ▼                    ▼               │
│  spec.md              plan.md              code + tests         │
│                       tasks.md                                  │
│                                                                  │
│  Gate: No ambiguity   Gate: Constitutional   Gate: Tests pass   │
│        markers              compliance                          │
└─────────────────────────────────────────────────────────────────┘
```

**Quality Gate Examples:**
- Specification → Plan: No unresolved clarification markers
- Plan → Work: Constitutional articles satisfied
- Work → Review: All tests passing
- Review → Merge: No critical findings

**Without This Layer:**
- Ad-hoc, inconsistent work patterns
- No traceability from requirements to code
- Quality issues discovered too late
- No enforcement of standards

---

### Layer 5: Integration

**Purpose:** Connect the AI to external tools, services, and capabilities.

**Why It Matters:**
- AI alone can only generate text
- Real development needs browsers, databases, APIs, CI/CD
- Tool integration expands what's possible
- External validation provides ground truth

**Core Concerns:**
| Concern | Question to Address |
|---------|---------------------|
| Tool Selection | Which external tools provide value? |
| Token Cost | How much context does each integration consume? |
| Authentication | How to securely connect to services? |
| Error Handling | What when external tools fail? |
| Capability Boundaries | What should AI do vs. delegate to tools? |

**Integration Categories:**

| Category | Examples | Use Cases |
|----------|----------|-----------|
| Code Execution | Shell, REPL, sandboxes | Run tests, scripts, builds |
| Browser Automation | Playwright, Puppeteer | UI testing, screenshots, scraping |
| Version Control | Git, GitHub/GitLab APIs | PRs, issues, history |
| Databases | PostgreSQL, MongoDB, Redis | Queries, migrations |
| External APIs | REST, GraphQL endpoints | Third-party services |
| Documentation | Framework docs, MDN | Reference lookup |

**Token Budget Awareness:**
Not all integrations are equal. Some consume significant context:
- GitHub MCP: ~26K tokens just for tool definitions
- Large API responses can consume thousands of tokens
- Strategy: Enable only what's needed per project

**Without This Layer:**
- AI limited to text generation
- No ability to verify code actually works
- Manual handoff for every external operation
- Disconnected from real development tools

---

### Layer 6: Compounding

**Purpose:** Transform the AI from stateless tool into a learning system.

**Why It Matters:**
- Without learning, every session is equally naive
- Mistakes repeat across projects and developers
- Discovered patterns should benefit future work
- The system should get better over time

**Core Concerns:**
| Concern | Question to Address |
|---------|---------------------|
| Learning Triggers | When should knowledge be captured? |
| Knowledge Extraction | How to distill learnings from sessions? |
| Knowledge Organization | How to categorize and structure knowledge? |
| Knowledge Retrieval | How to surface relevant knowledge when needed? |
| Knowledge Quality | How to ensure captured knowledge is accurate and useful? |

**The Compounding Loop:**

```
┌─────────────────────────────────────────────────────────────┐
│                    COMPOUNDING LOOP                          │
│                                                              │
│     ┌─────────┐                         ┌─────────┐         │
│     │  Work   │                         │ Surface │         │
│     │ Session │                         │Knowledge│         │
│     └────┬────┘                         └────▲────┘         │
│          │                                   │              │
│          ▼                                   │              │
│     ┌─────────┐     ┌─────────┐     ┌──────┴────┐         │
│     │ Reflect │────►│ Extract │────►│   Store   │         │
│     │         │     │ Pattern │     │ Knowledge │         │
│     └─────────┘     └─────────┘     └───────────┘         │
│                                                              │
│  "Each solved problem makes future problems easier"         │
└─────────────────────────────────────────────────────────────┘
```

**Knowledge Categories:**

| Category | Contains | Example |
|----------|----------|---------|
| Patterns | Reusable implementation approaches | "How we handle authentication" |
| Fixes | Solutions to specific problems | "Fix for CORS error with X" |
| Decisions | Architectural choices with rationale | "Why we chose PostgreSQL" |
| Anti-Patterns | What NOT to do | "Don't use mocks for DB tests" |
| Domain Expertise | Technology-specific knowledge | "React performance patterns" |

**Knowledge Quality Rules:**
- One problem per entry (searchable)
- Include exact error messages (findable)
- Show wrong AND right approach (instructive)
- Explain WHY it works (transferable)
- Include prevention strategy (proactive)

**Without This Layer:**
- Same mistakes repeated endlessly
- No institutional knowledge
- Senior developer knowledge stays in heads
- Each project starts from zero

---

### Layer 7: Measurement

**Purpose:** Track effectiveness and enable optimization.

**Why It Matters:**
- Can't improve what you can't measure
- Subjective "feels faster" isn't actionable
- Data reveals where the system is failing
- Metrics enable before/after comparisons

**Core Concerns:**
| Concern | Question to Address |
|---------|---------------------|
| Metrics Definition | What should we measure? |
| Data Collection | How to gather metrics without overhead? |
| Analysis | How to interpret the data? |
| Feedback Loops | How do metrics drive improvement? |
| Human Feedback | How to capture qualitative assessments? |

**Metrics Catalog:**

| Category | Metric | Target | Why It Matters |
|----------|--------|--------|----------------|
| Context | Token utilization % | <75% normal | Prevents degradation |
| Context | Compaction frequency | Lower is better | Indicates context efficiency |
| Quality | Tests passing % | 100% | Basic correctness |
| Quality | Spec→Code traceability | >90% | Requirements coverage |
| Compounding | Knowledge reuse rate | >50% | Learning is working |
| Compounding | Mistake recurrence | 0% for documented | Learnings are applied |
| Efficiency | Time to first working code | Decreasing trend | System improving |
| Efficiency | Rework rate | <10% | Getting it right first time |

**Evaluation Patterns:**

```
pass@k: At least 1 of k attempts succeeds
- k=1: 70%, k=3: 91%, k=5: 97%
- Use when: Need feature to work

pass^k: ALL k attempts must succeed
- k=1: 70%, k=3: 34%, k=5: 17%
- Use when: Consistency is critical
```

**Human Feedback Integration:**
- Explicit approval checkpoints
- "This helped" / "This didn't help" signals
- Confidence calibration over time

**Without This Layer:**
- No visibility into system effectiveness
- Can't justify AI investment
- No data to guide improvements
- Flying blind

---

## 1.3 Constitutional Governance

**Purpose:** Define immutable principles that govern all work.

The constitution is a **cross-cutting concern** that applies to all layers. It defines the "DNA" of how development happens in your environment.

### Why Constitutions Matter

- **Consistency:** Same standards apply regardless of who's working
- **Quality:** Prevents shortcuts that accumulate technical debt
- **Alignment:** Keeps AI focused on project values
- **Auditability:** Clear criteria for reviewing work

### Constitution Structure

```markdown
# Project Constitution

## Preamble
[Project purpose and core values]

## Core Articles

### Article I: [Principle Name]
[Statement of the principle]
- Enforcement: [How it's checked]
- Validation: [How compliance is verified]
- Exceptions: [When it can be waived and how]

### Article II: ...

## Amendment Process
[How the constitution can be changed]
```

### Example Constitutional Articles

| Article | Principle | Enforcement |
|---------|-----------|-------------|
| Spec-First | No implementation without specification | Planning phase requires spec reference |
| Test-First | Tests written before implementation | Work phase checks for test files |
| Simplicity | No premature abstraction | Review phase checks for over-engineering |
| Security | OWASP compliance | Security review agent |
| Accessibility | WCAG 2.1 AA | Accessibility review agent |

### Constitutional Enforcement Points

Constitutions are enforced at **quality gates** between workflow phases:

| Transition | Articles Checked |
|------------|------------------|
| Specify → Plan | Completeness, Clarity |
| Plan → Work | Spec-First, Simplicity |
| Work → Review | Test-First, Security |
| Review → Merge | All articles |

---

## 1.4 Self-Reinforcing Loops

The power of this architecture comes from **feedback loops** where layers reinforce each other:

### Loop 1: Research → Knowledge → Research

```
Research agents discover patterns
        ↓
/compound captures patterns to knowledge base
        ↓
Knowledge search surfaces patterns in future research
        ↓
Research becomes more efficient over time
```

### Loop 2: Mistakes → Reflection → Prevention

```
Error occurs during work
        ↓
Session reflection extracts the lesson
        ↓
Knowledge base stores the fix
        ↓
Constitutional check prevents recurrence
```

### Loop 3: Context Pressure → Optimization → Better Context

```
Context utilization exceeds threshold
        ↓
Context manager suggests optimization
        ↓
Checkpoints save state, compaction occurs
        ↓
More efficient context usage going forward
```

### Loop 4: Metrics → Analysis → Improvement

```
Measurements collected during work
        ↓
Analysis reveals bottlenecks/failures
        ↓
System configuration updated
        ↓
Metrics improve in next cycle
```

---

## 1.5 Implementing the Framework

The following chapters show how to implement this framework with specific tools:

- **Chapter 2:** Claude Code (agents, skills, commands, hooks, MCPs, rules)
- **Chapter 3:** Other AI Coding Tools (Codex CLI, Gemini CLI, Qwen CLI, Ollama)

The appendix provides concrete examples you can adapt for your environment.

---

# Chapter 2: Implementing with Claude Code

## 2.1 Claude Code Component Model

Claude Code provides a rich component system that maps naturally to the 7-layer architecture:

| Component Type | Description | Primary Layers |
|----------------|-------------|----------------|
| **CLAUDE.md** | Auto-loaded project context | L1 Context |
| **Rules** | Always-active behavioral constraints | L1 Context, L4 Execution |
| **Skills** | On-demand loaded expertise and workflows | All layers |
| **Agents** | Specialized sub-processes for specific tasks | L2 Orchestration |
| **Commands** | User-invoked workflow actions | L4 Execution |
| **Hooks** | Event-triggered automations | L3 Memory, L5 Integration |
| **MCPs** | External tool integrations | L5 Integration |
| **Templates** | Standardized output structures | L4 Execution |

### Component Hierarchy

```
┌─────────────────────────────────────────────────────────────────┐
│                    CLAUDE CODE COMPONENTS                        │
│                                                                  │
│  ALWAYS ACTIVE                                                   │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │ CLAUDE.md          Rules                                │    │
│  │ (auto-loaded)      (always enforced)                    │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                  │
│  EVENT-TRIGGERED                                                 │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │ Hooks                                                    │    │
│  │ (fire on SessionStart, Stop, PreCompact, PostToolUse)   │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                  │
│  USER-INVOKED                                                    │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │ Commands (/specify, /plan, /work, /review, etc.)        │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                  │
│  ON-DEMAND LOADED                                                │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │ Skills              Agents              MCPs             │    │
│  │ (expertise)         (sub-processes)     (integrations)   │    │
│  └─────────────────────────────────────────────────────────┘    │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 2.2 Layer-by-Layer Implementation Guide

### Layer 1: Context Management

**Goal:** Control what Claude knows, optimize token usage, prevent context exhaustion.

**Components to Build:**

| Component | Type | Purpose |
|-----------|------|---------|
| Project CLAUDE.md | Foundation | Auto-loaded project context, conventions, principles summary |
| Context monitoring | Skill | Track token usage, warn at thresholds, suggest optimization |
| Context budget | Rule | Enforce context-aware behavior in all operations |
| Model selection | Rule | Guide which model to use for which task type |

**CLAUDE.md Design Principles:**
- Keep it concise (summary level, not exhaustive)
- Link to detailed docs rather than embedding everything
- Include: project overview, key conventions, workflow commands, constitutional summary
- Meta-rules to prevent bloat

**Domain Expertise Strategy:**

Rather than searching the web for every question, build **domain expertise skills** for your technology stack:

```
skills/
├── languages/
│   ├── python-expertise/
│   ├── typescript-expertise/
│   └── ...
├── frameworks/
│   ├── react-expertise/
│   ├── nextjs-expertise/
│   └── ...
├── databases/
│   ├── postgresql-expertise/
│   └── ...
├── practices/
│   ├── tdd-expertise/
│   ├── api-design-expertise/
│   └── ...
└── infrastructure/
    ├── docker-expertise/
    └── ...
```

**Key Insight:** Domain expertise skills are loaded once and reused. Web search happens for every query. Build skills for stable knowledge, use search for current/emerging information.

**Example Context Budget Rule:**
```markdown
# Context Budget Rule

## Always
- Check context utilization before large operations
- Prefer smaller models (haiku) for exploration
- Prefer larger models (opus) for complex reasoning
- Load domain expertise skills instead of web searching

## When Context > 75%
1. Suggest checkpoint before continuing
2. Audit loaded skills and MCPs
3. Consider compaction after saving state

## Never
- Load entire codebases into context
- Enable all MCPs simultaneously
- Ignore context warnings
```

---

### Layer 2: Orchestration

**Goal:** Coordinate multiple agents for complex tasks, enable parallelization.

**Components to Build:**

| Component | Type | Purpose |
|-----------|------|---------|
| Research agents | Agents | Pattern discovery, documentation lookup |
| Review agents | Agents | Code review from multiple perspectives |
| Orchestration skill | Skill | Route tasks to appropriate patterns |

**Agent Design Principles:**

1. **Single Responsibility:** Each agent does one thing well
2. **Clear Triggers:** When should this agent be invoked?
3. **Defined Output:** What format does it return?
4. **Model Selection:** Which model is appropriate? (haiku for speed, opus for depth)

**Agent Categories to Consider:**

| Category | Purpose | Examples |
|----------|---------|----------|
| Research | Gather information before acting | Codebase analyzer, pattern finder, doc researcher |
| Specification | Ensure spec quality | Clarity checker, completeness auditor, testability reviewer |
| Review | Validate work against criteria | Security, performance, accessibility, compliance reviewers |
| Orchestration | Coordinate other agents | Fan-out coordinator, pipeline orchestrator |

**Orchestration Pattern Selection:**

| Task Characteristics | Pattern | Example |
|----------------------|---------|---------|
| Independent parallel work | Fan-Out | Run 5 reviewers simultaneously |
| Sequential dependencies | Pipeline | Specify → Plan → Work |
| Needs refinement | Iterative | Research until sufficient |
| Dynamic delegation | Master-Clone | Main agent spawns helpers as needed |

---

### Layer 3: Memory & Persistence

**Goal:** Maintain state across sessions, enable rollback, capture learnings.

**Components to Build:**

| Component | Type | Purpose |
|-----------|------|---------|
| Session memory skill | Skill | Checkpoints, session save/load |
| Error recovery skill | Skill | Failure handling, rollback, retry |
| Session start hook | Hook | Load previous context on startup |
| Pre-compact hook | Hook | Save state before compaction |
| Session end hook | Hook | Extract learnings when session ends |
| Checkpoint command | Command | Create named checkpoints |
| Rewind command | Command | Restore previous state |
| Abort command | Command | Graceful workflow termination |

**Checkpoint Strategy:**
- **Named checkpoints:** User-created before risky operations
- **Auto checkpoints:** Created at key moments (phase transitions, before destructive ops)
- **Content:** Conversation context, file states, task status

**Memory Storage Structure:**
```
.claude/memory/
├── checkpoints/
│   └── {timestamp}-{name}.json
├── session-summary.md
└── learnings/
    └── ...
```

---

### Layer 4: Execution

**Goal:** Define workflows, enforce quality gates, ensure constitutional compliance.

**Components to Build:**

| Component | Type | Purpose |
|-----------|------|---------|
| Workflow commands | Commands | /specify, /clarify, /plan, /work, /review, /compound |
| Brownfield commands | Commands | /propose, /archive (for existing systems) |
| Approval command | Command | /approve for HITL checkpoints |
| Constitutional check skill | Skill | Validate artifacts against constitution |
| Cross-validate skill | Skill | Ensure consistency across artifacts |
| Human checkpoint skill | Skill | Define HITL approval points |
| Quality gates rule | Rule | Phase transition requirements |
| Constitutional compliance rule | Rule | Enforce articles in all work |
| Templates | Templates | Spec, plan, tasks, constitution, proposal |

**Workflow Design:**

```
GREENFIELD (new projects):
/specify → /clarify → /plan → /work → /review → /compound

BROWNFIELD (existing systems):
/propose → /clarify → /plan → /work → /review → /archive → /compound
```

**Quality Gate Pattern:**
Each phase transition requires explicit validation:

| Transition | Gate Condition |
|------------|----------------|
| Specify → Plan | No unresolved clarification markers |
| Plan → Work | Constitutional articles satisfied |
| Work → Review | All tests passing |
| Review → Complete | No critical findings |

---

### Layer 5: Integration

**Goal:** Connect Claude to external tools and services.

**Components to Build:**

| Component | Type | Purpose |
|-----------|------|---------|
| MCP configurations | MCPs | External tool connections |
| Integration hooks | Hooks | Auto-run tools on events (e.g., lint on edit) |

**MCP Strategy:**
- **Budget-aware:** Each MCP consumes tokens for tool definitions
- **Project-specific:** Enable only what's needed
- **Prioritized:** Essential (git, shell) vs. optional (browser, database)

**Common MCPs:**
| MCP | Use Case | Token Cost |
|-----|----------|------------|
| Playwright | Browser automation, UI testing | Medium |
| GitHub | PR, issues, repo operations | High (~26K) |
| Database (Postgres, etc.) | Queries, migrations | Medium |

**Integration Hook Example:**
```json
{
  "name": "lint-on-edit",
  "event": "PostToolUse",
  "matcher": "tool == 'Edit' && file_path matches '\\.ts$'",
  "action": {
    "type": "command",
    "command": "npx eslint $file_path --fix"
  }
}
```

---

### Layer 6: Compounding

**Goal:** Capture learnings, build institutional knowledge.

**Components to Build:**

| Component | Type | Purpose |
|-----------|------|---------|
| Reflection loop skill | Skill | Extract patterns from sessions |
| Compound docs skill | Skill | Create structured knowledge entries |
| Knowledge search skill | Skill | Find relevant past learnings |
| Compound command | Command | Capture solved problems |
| Session-end hook | Hook | Trigger reflection on stop |

**Knowledge Base Structure:**
```
knowledge/
├── patterns/       # Reusable implementation approaches
├── fixes/          # Solutions to specific problems
├── decisions/      # Architectural choices with rationale
├── anti-patterns/  # What NOT to do
└── index.md        # Searchable index
```

**Knowledge Entry Template:**
```markdown
# [Problem Title]

## Problem
[What went wrong / what was the challenge]

## Error Message
```
[Exact error for searchability]
```

## Wrong Approach
[What didn't work and why]

## Solution
[What worked]

## Why It Works
[Explanation]

## Prevention
[How to avoid this in the future]

## Tags
[searchable, keywords]
```

---

### Layer 7: Measurement

**Goal:** Track effectiveness, enable improvement.

**Components to Build:**

| Component | Type | Purpose |
|-----------|------|---------|
| Eval harness skill | Skill | Run evaluations, track metrics |
| Metrics command | Command | View metrics dashboard |
| Context status command | Command | Show context utilization |
| Debug command | Command | Show current system state |
| Trace command | Command | Show decision history |
| Diagnose command | Command | Analyze failures |
| Logs command | Command | View execution history |

**Metrics to Track:**
- Context utilization over time
- Knowledge reuse rate
- Mistake recurrence rate
- Time to completion trends
- Quality gate pass/fail rates

---

## 2.3 Domain Expertise Strategy

**The Problem:** Research agents searching the web for every question is:
- Token expensive (5,000-15,000 tokens per search)
- Slow (3-10 seconds latency)
- Inconsistent (results vary)

**The Solution:** Build domain expertise skills for stable knowledge, reserve web search for current/emerging information.

### Two-Tier Knowledge Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│ TIER 1: Domain Expertise Skills (Pre-built, Offline)           │
│                                                                  │
│ Loaded on-demand based on project context                       │
│ ~500-2,000 tokens per skill                                     │
│ <1 second to load                                               │
│                                                                  │
│ Build for: Languages, frameworks, databases, practices          │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼ Only if Tier 1 doesn't have answer
┌─────────────────────────────────────────────────────────────────┐
│ TIER 2: Web Search (On-demand)                                  │
│                                                                  │
│ Use for: Version-specific docs, emerging patterns, APIs         │
│ ~5,000-15,000 tokens per search                                 │
│ 3-10 seconds latency                                            │
│                                                                  │
│ Results captured back to Tier 1 via /compound                   │
└─────────────────────────────────────────────────────────────────┘
```

### Building Domain Expertise Skills

**Skill Structure:**
```
skills/
└── {domain}-expertise/
    ├── SKILL.md           # Router + essential principles
    ├── references/        # Detailed knowledge
    │   ├── patterns.md
    │   ├── anti-patterns.md
    │   ├── common-errors.md
    │   └── ...
    └── workflows/         # Procedural guidance
        └── ...
```

**What to Include:**
- Core principles and idioms
- Common patterns with examples
- Anti-patterns and pitfalls
- Frequent errors and solutions
- Performance considerations
- Security considerations

**What NOT to Include:**
- Version-specific API details (use web search)
- Rapidly changing information
- Exhaustive reference documentation

---

## 2.4 Sample Implementation Roadmap

### Phase 1: Foundation (Weeks 1-2)
- [ ] CLAUDE.md with project context
- [ ] Context management skill
- [ ] Context budget rule
- [ ] Error recovery skill
- [ ] Basic templates

### Phase 2: Core Workflow (Weeks 3-4)
- [ ] Workflow commands (/specify, /clarify, /plan, /work)
- [ ] Research agents for your domain
- [ ] Specification agents
- [ ] Constitutional check skill
- [ ] Cross-validate skill

### Phase 3: Memory & Review (Weeks 5-6)
- [ ] Session memory skill
- [ ] Checkpoint/rewind/abort commands
- [ ] Session lifecycle hooks
- [ ] Review agents for your quality criteria
- [ ] /review command

### Phase 4: HITL & Brownfield (Weeks 7-8)
- [ ] Human checkpoint skill
- [ ] /approve command
- [ ] /propose and /archive commands (if needed)
- [ ] Destructive operation protection

### Phase 5: Compounding (Weeks 9-10)
- [ ] Reflection loop skill
- [ ] Knowledge search skill
- [ ] /compound command
- [ ] Domain expertise skills for your stack

### Phase 6: Measurement (Weeks 11-12)
- [ ] Debugging commands (/debug, /trace, /diagnose, /logs)
- [ ] Metrics tracking
- [ ] MCP integrations
- [ ] Documentation

---

# Chapter 3: Implementing with Other AI Coding Tools

The 7-layer framework applies regardless of which AI coding tool you use. This chapter maps the framework to other popular tools.

## 3.1 Tool Comparison Matrix

| Capability | Claude Code | Codex CLI | Gemini CLI | Qwen CLI | Ollama |
|------------|-------------|-----------|------------|----------|--------|
| Custom agents | Yes (agents/) | Limited | Limited | Limited | Via prompts |
| Custom commands | Yes (commands/) | Via scripts | Via scripts | Via scripts | Via scripts |
| Skills/knowledge | Yes (skills/) | Via files | Via files | Via files | Via files |
| Hooks/events | Yes (hooks) | Limited | Limited | Limited | Manual |
| External tools | Yes (MCPs) | Via shell | Via shell | Via shell | Via shell |
| Rules | Yes (rules/) | Via prompts | Via prompts | Via prompts | Via prompts |
| Context file | CLAUDE.md | Custom | Custom | Custom | Custom |

## 3.2 Codex CLI Implementation

OpenAI's Codex CLI provides a terminal-based interface to GPT models.

### Layer Mapping

| Layer | Codex CLI Approach |
|-------|-------------------|
| L1 Context | Custom context files, system prompts |
| L2 Orchestration | Shell scripts coordinating multiple calls |
| L3 Memory | File-based checkpoints, conversation logs |
| L4 Execution | Wrapper scripts for workflows |
| L5 Integration | Shell commands, API calls |
| L6 Compounding | Knowledge files, RAG integration |
| L7 Measurement | Logging, external analytics |

### Implementation Patterns

**Context Management:**
```bash
# Load project context
codex --system-prompt "$(cat .codex/context.md)" "$@"
```

**Workflow Commands:**
```bash
# /specify equivalent
#!/bin/bash
codex --system-prompt "$(cat .codex/specify-prompt.md)" \
      --context "$(cat specs/)" \
      "$1"
```

**Knowledge Integration:**
```bash
# Search knowledge base before query
relevant=$(grep -l "$query" knowledge/*.md | head -3 | xargs cat)
codex --context "$relevant" "$query"
```

### Directory Structure
```
.codex/
├── context.md           # Project context (like CLAUDE.md)
├── prompts/             # System prompts for different modes
│   ├── specify.md
│   ├── plan.md
│   ├── work.md
│   └── review.md
├── workflows/           # Shell scripts for workflows
├── knowledge/           # Knowledge base files
└── checkpoints/         # Saved states
```

---

## 3.3 Gemini CLI Implementation

Google's Gemini CLI provides access to Gemini models from the terminal.

### Layer Mapping

| Layer | Gemini CLI Approach |
|-------|---------------------|
| L1 Context | System instructions, context files |
| L2 Orchestration | Shell scripts, function calling |
| L3 Memory | File-based persistence |
| L4 Execution | TOML command definitions |
| L5 Integration | Tool declarations, shell |
| L6 Compounding | RAG with embeddings |
| L7 Measurement | Logging, analytics |

### Implementation Patterns

**Context File (TOML format):**
```toml
# .gemini/config.toml
[system]
instructions = """
You are working on [project].
Follow these principles: [...]
"""

[tools]
enabled = ["shell", "file_read", "file_write"]
```

**Workflow Commands:**
```toml
# .gemini/commands/specify.toml
name = "specify"
description = "Create feature specification"
system_prompt = """
You are a Specification Architect.
Create specs following this template: {{template}}
"""
```

### Directory Structure
```
.gemini/
├── config.toml          # Main configuration
├── commands/            # TOML command definitions
├── prompts/             # System prompts
├── knowledge/           # Knowledge files
└── tools/               # Tool configurations
```

---

## 3.4 Qwen CLI Implementation

Alibaba's Qwen CLI provides access to Qwen models.

### Layer Mapping

| Layer | Qwen CLI Approach |
|-------|-------------------|
| L1 Context | System prompts, context injection |
| L2 Orchestration | Script coordination |
| L3 Memory | File-based persistence |
| L4 Execution | Wrapper scripts |
| L5 Integration | Shell commands |
| L6 Compounding | Knowledge files |
| L7 Measurement | Logging |

### Implementation Patterns

Similar to Codex CLI, Qwen CLI can be wrapped with shell scripts to implement the framework:

```bash
#!/bin/bash
# qwen-workflow.sh

CONTEXT=$(cat .qwen/context.md)
KNOWLEDGE=$(search_knowledge "$1")

qwen chat \
  --system "$CONTEXT" \
  --context "$KNOWLEDGE" \
  --query "$1"
```

### Directory Structure
```
.qwen/
├── context.md           # Project context
├── workflows/           # Shell script workflows
├── prompts/             # System prompts
└── knowledge/           # Knowledge base
```

---

## 3.5 Ollama (Local Models) Implementation

Ollama enables running models locally, giving full control over the environment.

### Layer Mapping

| Layer | Ollama Approach |
|-------|-----------------|
| L1 Context | Modelfiles, system prompts |
| L2 Orchestration | Application code (Python, etc.) |
| L3 Memory | Database, file system |
| L4 Execution | Application layer |
| L5 Integration | Full system access |
| L6 Compounding | Vector DB, RAG |
| L7 Measurement | Full instrumentation |

### Advantages of Local Models

- **Privacy:** Code never leaves your machine
- **Customization:** Fine-tune models for your domain
- **Cost:** No per-token charges after hardware
- **Control:** Full control over model behavior

### Implementation Patterns

**Custom Modelfile:**
```dockerfile
# Modelfile for development assistant
FROM codellama:13b

SYSTEM """
You are a development assistant for [project].
Follow these principles: [...]
"""

PARAMETER temperature 0.7
PARAMETER num_ctx 8192
```

**Python Orchestration:**
```python
import ollama

class DevelopmentAssistant:
    def __init__(self):
        self.context = self.load_context()
        self.knowledge = KnowledgeBase()

    def specify(self, feature_description):
        relevant_knowledge = self.knowledge.search(feature_description)
        response = ollama.generate(
            model='development-assistant',
            prompt=f"""
            Context: {self.context}
            Knowledge: {relevant_knowledge}
            Task: Create specification for: {feature_description}
            """
        )
        return response
```

### Directory Structure
```
.ollama/
├── Modelfile            # Custom model definition
├── src/                 # Orchestration code
│   ├── assistant.py
│   ├── knowledge.py
│   └── workflows.py
├── knowledge/           # Knowledge base
└── checkpoints/         # Saved states
```

---

## 3.6 Cross-Tool Patterns

Regardless of which tool you use, these patterns apply:

### Pattern 1: Context File
Every tool benefits from a project context file that's loaded automatically or explicitly:
- Claude Code: `CLAUDE.md`
- Others: Custom context files loaded via scripts

### Pattern 2: Workflow Scripts
Wrap the AI tool in scripts that implement your workflows:
```bash
specify() { ... }
plan() { ... }
work() { ... }
review() { ... }
```

### Pattern 3: Knowledge-First Search
Before asking the AI to search the web:
1. Check local knowledge base
2. Check domain expertise files
3. Only then fall back to web search
4. Capture new learnings back to knowledge base

### Pattern 4: Checkpoint Discipline
Implement checkpoint/restore regardless of tool:
```bash
checkpoint() {
    timestamp=$(date +%Y%m%d-%H%M%S)
    cp -r .state "checkpoints/$timestamp-$1"
}

restore() {
    cp -r "checkpoints/$1" .state
}
```

### Pattern 5: Constitutional Validation
Implement quality gates as validation scripts:
```bash
validate_spec() {
    # Check for ambiguity markers
    if grep -q "\[NEEDS CLARIFICATION\]" "$1"; then
        echo "FAIL: Unresolved clarifications"
        return 1
    fi
    echo "PASS"
}
```

---

# Appendix: Reference Materials

The following reference materials are provided as separate documents in the `appendix/` and `examples/` directories:

## Appendix Documents

| Document | Description |
|----------|-------------|
| `appendix/component-inventory.md` | Complete list of all component types with descriptions |
| `appendix/constitutional-articles.md` | Example constitutional articles |
| `appendix/workflow-diagrams.md` | Detailed workflow diagrams |
| `appendix/metrics-catalog.md` | Complete metrics definitions |
| `appendix/knowledge-templates.md` | Templates for knowledge entries |

## Example Implementations

| Directory | Contents |
|-----------|----------|
| `examples/claude-code/` | Complete Claude Code plugin example |
| `examples/codex-cli/` | Codex CLI implementation example |
| `examples/gemini-cli/` | Gemini CLI implementation example |
| `examples/qwen-cli/` | Qwen CLI implementation example |
| `examples/ollama/` | Ollama implementation example |

---

# Document History

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | 2024-XX-XX | Initial framework document |

---

*This framework is designed to be adapted to your specific needs. The 7 layers provide the structure; you provide the domain expertise and project-specific components.*
