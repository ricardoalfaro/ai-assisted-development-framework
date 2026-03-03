# Codex CLI Implementation Example

This directory contains example implementations of the 7-Layer Architecture for OpenAI's Codex CLI.

## Structure

```
codex-cli/
├── README.md                    # This file
├── .codex/
│   └── context.md               # Project context (like CLAUDE.md)
├── prompts/                     # System prompts for different modes
│   ├── specify.md
│   ├── plan.md
│   ├── work.md
│   └── review.md
├── workflows/                   # Shell scripts implementing workflows
│   ├── specify.sh
│   ├── plan.sh
│   ├── work.sh
│   └── review.sh
├── knowledge/                   # Knowledge base
│   ├── patterns/
│   ├── fixes/
│   └── decisions/
├── checkpoints/                 # Session state saves
└── scripts/                     # Utility scripts
    ├── search-knowledge.sh
    ├── checkpoint.sh
    └── restore.sh
```

## Key Differences from Claude Code

| Claude Code | Codex CLI Equivalent |
|-------------|---------------------|
| CLAUDE.md | .codex/context.md |
| Skills | Prompts + Shell scripts |
| Agents | Separate CLI calls |
| Commands | Shell wrapper scripts |
| Hooks | Manual triggers |
| MCPs | Direct tool calls |

## Implementation Approach

### Context Management (L1)
```bash
# Load context with every call
codex --system-prompt "$(cat .codex/context.md)" "$@"
```

### Orchestration (L2)
```bash
# Fan-out pattern example
review_security &
review_performance &
review_accessibility &
wait
# Synthesize results
```

### Memory (L3)
```bash
# Checkpoint
./scripts/checkpoint.sh "before-refactor"

# Restore
./scripts/restore.sh "before-refactor"
```

### Execution (L4)
```bash
# Workflow command
./workflows/specify.sh "user authentication feature"
```

## Getting Started

1. Install Codex CLI
2. Copy this directory structure
3. Customize `.codex/context.md`
4. Adapt workflow scripts
5. Build domain-specific prompts

## Notes

These are **examples**. The 7-Layer principles apply regardless of exact implementation.
