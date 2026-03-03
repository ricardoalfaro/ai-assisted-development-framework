# Qwen CLI Implementation Example

This directory contains example implementations of the 7-Layer Architecture for Alibaba's Qwen CLI.

## Structure

```
qwen-cli/
├── README.md                    # This file
├── .qwen/
│   └── context.md               # Project context
├── prompts/                     # System prompts
│   ├── specify.md
│   ├── plan.md
│   ├── work.md
│   └── review.md
├── workflows/                   # Shell scripts
│   ├── specify.sh
│   ├── plan.sh
│   ├── work.sh
│   └── review.sh
├── knowledge/                   # Knowledge base
│   ├── patterns/
│   ├── fixes/
│   └── decisions/
└── checkpoints/                 # Session saves
```

## Key Differences from Claude Code

| Claude Code | Qwen CLI Equivalent |
|-------------|---------------------|
| CLAUDE.md | .qwen/context.md |
| Skills | Prompts + scripts |
| Commands | Shell wrapper scripts |
| Agents | Separate CLI calls |
| Rules | System prompt rules |

## Implementation Approach

### Context Management (L1)
```bash
#!/bin/bash
# qwen-with-context.sh

CONTEXT=$(cat .qwen/context.md)
KNOWLEDGE=$(./scripts/search-knowledge.sh "$1")

qwen chat \
  --system "$CONTEXT" \
  --context "$KNOWLEDGE" \
  --query "$1"
```

### Orchestration (L2)
```bash
#!/bin/bash
# workflows/review.sh

# Fan-out: Run reviews in parallel
./review-security.sh "$1" > /tmp/security.md &
./review-performance.sh "$1" > /tmp/performance.md &
./review-quality.sh "$1" > /tmp/quality.md &
wait

# Synthesize results
cat /tmp/*.md | ./synthesize-review.sh
```

### Memory (L3)
```bash
#!/bin/bash
# scripts/checkpoint.sh

TIMESTAMP=$(date +%Y%m%d-%H%M%S)
NAME=${1:-auto}

mkdir -p checkpoints/$TIMESTAMP-$NAME
cp -r .qwen/state checkpoints/$TIMESTAMP-$NAME/
echo "Checkpoint created: $TIMESTAMP-$NAME"
```

### Execution (L4)
```bash
#!/bin/bash
# workflows/specify.sh

FEATURE="$1"

# Load context
CONTEXT=$(cat .qwen/context.md)

# Load prompt
PROMPT=$(cat prompts/specify.md)

# Execute
qwen chat \
  --system "$CONTEXT" \
  --prompt "$PROMPT" \
  --query "Create specification for: $FEATURE"
```

## Getting Started

1. Install Qwen CLI
2. Copy this directory structure
3. Customize `.qwen/context.md`
4. Adapt workflow scripts
5. Build domain prompts

## Model Selection

Qwen offers multiple model sizes:

| Model | Use Case |
|-------|----------|
| qwen-turbo | Fast exploration |
| qwen-plus | Balanced |
| qwen-max | Complex reasoning |

Configure in scripts:
```bash
qwen chat --model qwen-max "$@"
```

## Notes

Similar pattern to Codex CLI - shell scripts orchestrate the AI calls.
