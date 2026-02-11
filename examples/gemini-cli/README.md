# Gemini CLI Implementation Example

This directory contains example implementations of the 7-Layer Architecture for Google's Gemini CLI.

## Structure

```
gemini-cli/
├── README.md                    # This file
├── .gemini/
│   ├── config.toml              # Main configuration
│   └── context.md               # Project context
├── commands/                    # TOML command definitions
│   ├── specify.toml
│   ├── plan.toml
│   ├── work.toml
│   └── review.toml
├── prompts/                     # System prompts
│   └── ...
├── workflows/                   # Shell scripts
│   └── ...
├── knowledge/                   # Knowledge base
│   └── ...
└── checkpoints/                 # Session saves
```

## Key Differences from Claude Code

| Claude Code | Gemini CLI Equivalent |
|-------------|----------------------|
| CLAUDE.md | .gemini/context.md |
| Skills | TOML configs + prompts |
| Commands | TOML command definitions |
| Rules | System instructions |
| Hooks | Manual/script triggers |

## Configuration (TOML)

### Main Config
```toml
# .gemini/config.toml
[system]
instructions = """
You are working on [project].
Follow these principles: [...]
"""

[tools]
enabled = ["shell", "file_read", "file_write"]

[model]
name = "gemini-pro"
temperature = 0.7
```

### Command Definition
```toml
# commands/specify.toml
[command]
name = "specify"
description = "Create feature specification"

[prompt]
system = """
You are a Specification Architect.
Create specs using Shape Up methodology.
"""

[arguments]
feature_description = { required = true }
```

## Implementation Approach

### Context Management (L1)
- Use `.gemini/context.md` for project context
- Configure model parameters in `config.toml`
- System instructions act as rules

### Orchestration (L2)
- Use function calling for tool use
- Shell scripts for multi-step workflows
- TOML configs for command definitions

### Memory (L3)
- File-based checkpoints
- Conversation history in files
- Knowledge base in markdown

### Execution (L4)
- TOML command definitions
- Quality gates in scripts
- Constitutional checks as prompts

## Getting Started

1. Install Gemini CLI
2. Copy this directory structure
3. Configure `.gemini/config.toml`
4. Customize context and commands
5. Build domain-specific configurations

## Notes

TOML provides structured configuration that maps well to the 7-Layer architecture.
