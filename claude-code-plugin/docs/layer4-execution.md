# Layer 4: Execution

## Why This Layer Matters

Layer 4 defines and governs how work gets done. Without it, AI work is ad-hoc -- no consistent workflow, no quality gates, no traceability from requirements to code, and no enforcement of project principles.

### What Goes Wrong Without Execution Governance

**Ad-hoc work patterns.** Without defined workflows, each task follows a different process. Some get specifications, some don't. Some get reviewed, some don't. Quality depends on whoever happens to remember to check.

**No traceability.** When a bug is found, there's no path back to the requirement that defined the behavior. When a requirement changes, there's no path forward to the code that implements it.

**Quality discovered too late.** Security vulnerabilities, accessibility issues, and spec deviations surface in production rather than during development. The cost of fixing grows exponentially the later issues are found.

**No enforcement of principles.** Constitutional articles exist on paper but are not checked. Spec-first development is aspirational, not enforced. Test-first is a suggestion, not a gate.

### The Core Insight

Execution governance operates through two mechanisms:

1. **Workflows** define the sequence of phases: specify → plan → work → review. Each phase has a specific purpose, specific outputs, and specific entry/exit conditions.
2. **Quality gates** enforce standards at phase transitions. A gate is a set of conditions that must be true before proceeding. Gates cannot be skipped.

L4 builds the infrastructure for both. The workflows are implemented as command-skills (user-invokable). The gates are implemented as rules (always-active) and skills (on-demand validation).

---

## What Must Be Considered

The framework defines five core concerns for Layer 4.

### 1. Workflow Definition

**Question:** What phases does work go through?

Two workflows are defined: greenfield (new features) and brownfield (existing system changes). Both share the core phases (clarify, plan, work, review) but differ in entry and exit points.

### 2. Quality Gates

**Question:** What must be true before proceeding?

Four gate transitions are defined, each with specific conditions. The `quality-gates` rule enforces these in every workflow execution.

### 3. Artifact Standards

**Question:** What outputs does each phase produce?

Templates in `templates/` define the structure for specifications, plans, task breakdowns, proposals, and knowledge entries. Commands use these templates to produce consistent outputs.

### 4. Validation

**Question:** How to verify work meets requirements?

The `cross-validate` skill checks consistency across artifacts (spec ↔ plan ↔ tests ↔ code). Review agents validate specific quality dimensions. The `constitutional-check` skill validates against project principles.

### 5. Constitutional Compliance

**Question:** Does work align with project principles?

The `constitutional-compliance` rule maps articles to enforcement points. The `constitutional-check` skill performs formal validation at gates. Review agents check specific articles during `/review`.

---

## The Scope Decision: 30 Components, Not 44

The component inventory lists 44+ components across L4-L7. After dependency analysis, 30 are built now and the rest are deferred.

### Why Not All 44?

The same Simplicity principle from L1-L3 applies:

- **Commands as skills** are immediately invokable -- a user can say `/specify` today
- **Rules** are always active -- they enforce gates in every session
- **Templates** provide structure for command outputs
- **Review agents** complete the L2 agent set, enabling `/review`
- **Measurement commands** (`/metrics`, `/debug`, etc.) need L7 infrastructure
- **`/compound`** needs L6 Compounding workflows

### Dependency Analysis

| Component Type | Count | Decision |
|----------------|-------|----------|
| Workflow command-skills | 8 | **Built in L4** (specify, clarify, plan, work, review, propose, archive, approve) |
| Memory command-skills | 3 | **Built in L4** (checkpoint, rewind, abort -- wrapping L3 skills) |
| Execution skills | 3 | **Built in L4** (constitutional-check, cross-validate, human-checkpoint) |
| Rules | 2 | **Built in L4** (quality-gates, constitutional-compliance) |
| Specification agents | 2 | **Built in L4** (consistency-validator, testability-reviewer -- deferred from L2) |
| Review agents | 9 | **Built in L4** (all 9 review agents -- deferred from L2) |
| Templates | 6 | **Built in L4** (spec, plan, tasks, constitution, knowledge, proposal) |
| `/compound` command | 1 | **Deferred to L6** (Compounding concern) |
| Measurement commands | 6 | **Deferred to L7** (/metrics, /context-status, /debug, /trace, /diagnose, /logs) |

---

## How It Is Implemented with Claude Code Components

Layer 4 introduces two new component types to the plugin: **Templates** and **Rules** (L4-specific). It also adds Skills (command-skills and execution skills) and Agents, following established patterns.

### Component 1: Command-Skills (11 commands)

**What they are:** Skills at `skills/{name}/SKILL.md` that represent user-invokable commands. When a user says `/specify`, Claude Code loads the skill from `skills/specify/SKILL.md`.

**Why skills, not a separate "commands" type:** Claude Code has no native "command" registration. Skills with descriptive YAML frontmatter are auto-detected and invokable by the user or by Claude. The skill format provides the same capability with no additional infrastructure.

### Component 2: Execution Skills (3 skills)

**What they are:** On-demand expertise for quality validation:
- `constitutional-check` -- validates artifacts against constitutional articles
- `cross-validate` -- ensures consistency across related artifacts
- `human-checkpoint` -- manages HITL approval points

**Why skills, not rules:** These are invoked at specific moments (gate checks, phase transitions), not always active. Making them rules would waste tokens in every session. Rules point to these skills when validation is needed.

### Component 3: Rules (2 rules)

**What they are:** Always-active constraints at `.claude/rules/`:
- `quality-gates.md` -- defines gate conditions and severity (P1-P4)
- `constitutional-compliance.md` -- maps articles to enforcement points

**Why rules, not skills:** Gate awareness must be always-on. The AI must know about gates without being explicitly told. Rules are loaded in every session and provide this continuous awareness.

### Component 4: Agents (11 agents)

**Specification agents (2):**
- `consistency-validator` -- find contradictions in documents
- `testability-reviewer` -- verify requirements are testable

**Review agents (9):** Run in fan-out during `/review`. Three use sonnet (security-sentinel, constitutional-checker, data-integrity-guardian) for P1-blocking concerns requiring deeper reasoning. Six use haiku for pattern-based evaluation.

### Component 5: Templates (6 templates)

**What they are:** Markdown files at `templates/` defining the output structure for workflow commands. Contain placeholder sections that commands fill in.

**Why templates:** Consistent outputs across sessions and developers. The `/specify` command always produces a spec with the same sections, making specs comparable and auditable.

---

## Workflow Definitions

### Greenfield Workflow (New Features)

```
/specify → /clarify → /plan → /approve → /work → /review
```

1. **`/specify`** -- Research (fan-out 3 agents) → Draft spec → Validate (fan-out 4 agents) → Output: `specs/{feature}/spec.md`
2. **`/clarify`** -- Present `[NEEDS CLARIFICATION]` markers → User decides → Update spec
3. **`/plan`** -- Research (fan-out 3 agents) → Draft plan + tasks → Constitutional check → Output: `specs/{feature}/plan.md`, `tasks.md`
4. **`/approve`** -- HITL checkpoint: user reviews plan before implementation
5. **`/work`** -- Task loop (WIP=1): write test → implement → validate → next task
6. **`/review`** -- Fan-out 9 review agents → Synthesize → Triage by severity → Gate: no P1s

### Brownfield Workflow (Existing System Changes)

```
/propose → /clarify → /plan → /approve → /work → /review → /archive
```

Adds two commands:
- **`/propose`** at the start -- analyze existing system, create change proposal with delta specs
- **`/archive`** at the end -- merge delta specs back to source specs, archive the change folder

---

## Quality Gates

### Gate Definitions

| Transition | Condition | Enforcement |
|------------|-----------|-------------|
| Specify → Plan | No `[NEEDS CLARIFICATION]` markers | Scan spec before proceeding |
| Plan → Work | Constitutional articles I, III satisfied | `constitutional-check` skill |
| Work → Review | All tests passing | Test suite verification |
| Review → Complete | No P1 findings | Review agent synthesis |

### Severity System

| Severity | Label | Impact | Action |
|----------|-------|--------|--------|
| P1 | Critical | Blocks progress | Must resolve |
| P2 | High | Significant concern | Should resolve |
| P3 | Medium | Improvement opportunity | Address when practical |
| P4 | Low | Minor suggestion | Optional |

P1 findings cannot be waived. P2-P4 can be deferred with documented justification.

---

## Constitutional Enforcement

### Enforcement Points

| Phase | Articles Checked | Result |
|-------|------------------|--------|
| `/plan` | I (Spec-First), III (Simplicity) | Gate blocks if violated |
| `/work` | II (Test-First), IV (Integration-First) | Continuous enforcement |
| `/review` | All (I-X via review agents) | P1 blocks, P2-P4 triaged |

### Review Agent → Article Mapping

| Article | Primary Reviewer | Blocking? |
|---------|-----------------|-----------|
| V. Security | `security-sentinel` (sonnet) | P1 |
| VI. Accessibility | `accessibility-guardian` | P1 for UI |
| VII. Performance | `performance-oracle` | P2 |
| VIII. Documentation | Review synthesis | P3 |
| IX. Code Review | Workflow (review phase exists) | Automatic |
| X. Observability | Review synthesis | P3 |

---

## L1-L4 Interaction

### Context Cost of Commands

Each workflow command has a different context footprint:

| Command | Context Impact | Notes |
|---------|---------------|-------|
| `/specify` | High (~14K tokens from 7 agents) | Fan-out 3 research + 4 spec agents |
| `/review` | High (~18K tokens from 9 agents) | Fan-out 9 review agents |
| `/plan` | Medium (~6K tokens from 3 agents) | Fan-out 3 research agents |
| `/clarify`, `/work` | Low | In-context work, no agents |

The context-budget rule's thresholds apply: at 50%+ utilization, consider compacting before high-cost commands. At 75%, checkpoint before running `/review`.

---

## L2-L4 Interaction

### Agents in Workflows

L4 commands are the primary consumers of L2 agents:
- `/specify` orchestrates research + specification agents (fan-out pattern)
- `/plan` orchestrates research agents (fan-out pattern)
- `/review` orchestrates review agents (fan-out pattern)
- The orchestrator skill's Agent Directory now contains all 21 agents

### Model Selection in Review

Three review agents use sonnet (security-sentinel, constitutional-checker, data-integrity-guardian) because they handle P1-blocking concerns requiring deeper reasoning. This follows the model-selection rule's heuristic: "start with lowest cost that could succeed, escalate if needed."

---

## L3-L4 Interaction

### Memory Commands Wrap L3 Skills

L3 built the skills; L4 wraps them in commands:
- `/checkpoint` wraps `session-memory` skill's "Create Checkpoint"
- `/rewind` wraps `session-memory` skill's "List/Describe Checkpoint" + git operations
- `/abort` wraps `error-recovery` skill's Abort Protocol

This follows the established pattern: L3 built `session-memory` and `error-recovery` as skills because they could be tested immediately. L4 wraps them in commands for user invocation.

---

## Components Deferred to Later Layers

### Deferred to Layer 6 (Compounding)

| Component | Purpose | Why Deferred |
|-----------|---------|--------------|
| `/compound` command | Capture learnings from solved problems | Knowledge extraction is a Compounding concern |
| Knowledge population | Create entries in `knowledge/` | `/compound` workflow is L6 |

### Deferred to Layer 7 (Measurement)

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

| L4 Concern | Primary Component | Secondary Component | Rationale |
|------------|-------------------|---------------------|-----------|
| Workflow Definition | Command-skills (11) | Orchestrator skill (routing) | Commands define phases; orchestrator routes agents |
| Quality Gates | `quality-gates` rule | `constitutional-check` skill | Rule is always-on; skill validates on demand |
| Artifact Standards | Templates (6) | Command-skills (use templates) | Templates define structure; commands fill them |
| Validation | `cross-validate` skill + review agents | `spec-compliance-reviewer` | Skill checks consistency; agents check quality |
| Constitutional Compliance | `constitutional-compliance` rule | `constitutional-checker` agent | Rule maps enforcement; agent checks at review |

### The Key Architectural Insight

L4 follows the same principle as L1-L3: keep always-present components minimal and push detailed logic into on-demand components. The rules (~30-60 lines each) provide always-on gate awareness. The command-skills provide detailed workflow logic only when invoked. The review agents provide deep analysis only during `/review`.

The "commands are skills" decision is fundamental: it means L4 requires no new Claude Code infrastructure. Skills are the universal component type -- always-on rules, on-demand skills, user-invokable commands, and spawnable agents all use the same file-based pattern with different loading triggers.
