# Knowledge Base Index

> Entries are added through the `/compound` workflow (Layer 6). This index is the entry point for the `knowledge-searcher` agent.

## Patterns
- [Skills Not Agents for Context-Dependent Logic](patterns/architecture/skills-not-agents-for-context-logic.md) -- Use skills when the component needs current session state
- [On-Demand Computation Over Persistent Storage](patterns/architecture/on-demand-computation.md) -- Derive metrics from existing artifacts instead of maintaining a data store
- [Thin Hooks + Rich Skills for Event Processing](patterns/event-processing/thin-hooks-rich-skills.md) -- Shell hooks capture metadata; AI skills do the analysis
- [Honest Fidelity Labeling for Metrics](patterns/measurement/honest-fidelity-labeling.md) -- Tag every metric with its data quality level
- [Separate Framework Skills from Project Utilities](patterns/architecture/separate-framework-from-utilities.md) -- Distinguish core skills from temporary workarounds

## Fixes
- [Skills Must Live in .claude/skills/ for Slash Command Discovery](fixes/claude-code/skills-directory-location.md) -- Skills at project root are not discovered as slash commands

## Decisions
- [ADR-001: Skip Layer 5 (Integration) as Project-Specific](decisions/adr-001-skip-l5-integration.md) -- L5 components depend on project-specific tool choices
- [ADR-002: Granola MCP Integration Approach](decisions/adr-002-granola-mcp-integration-approach.md) -- Evaluate official MCP vs. custom wrapper for CoS

## Anti-Patterns
_No entries yet._

## Domain Expertise
_No entries yet._

---

## Recently Added
- 2026-02-18: [Skills Not Agents for Context-Dependent Logic](patterns/architecture/skills-not-agents-for-context-logic.md)
- 2026-02-18: [On-Demand Computation Over Persistent Storage](patterns/architecture/on-demand-computation.md)
- 2026-02-18: [Thin Hooks + Rich Skills for Event Processing](patterns/event-processing/thin-hooks-rich-skills.md)
- 2026-02-18: [Honest Fidelity Labeling for Metrics](patterns/measurement/honest-fidelity-labeling.md)
- 2026-02-18: [ADR-001: Skip Layer 5 (Integration)](decisions/adr-001-skip-l5-integration.md)
- 2026-02-19: [Skills Must Live in .claude/skills/](fixes/claude-code/skills-directory-location.md)
- 2026-02-19: [Separate Framework Skills from Project Utilities](patterns/architecture/separate-framework-from-utilities.md)
- 2026-02-19: [ADR-002: Granola MCP Integration Approach](decisions/adr-002-granola-mcp-integration-approach.md)

## Needs Expansion
_No entries yet._
