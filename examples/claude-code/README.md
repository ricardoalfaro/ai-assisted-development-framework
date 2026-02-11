# Claude Code Implementation Example

This directory contains example implementations of the 7-Layer Architecture for Claude Code.

## Structure

```
claude-code/
├── README.md                    # This file
├── .claude-plugin/
│   └── plugin.json              # Plugin metadata
├── CLAUDE.md                    # Project context example
├── agents/                      # Example agents
│   ├── research/
│   ├── specification/
│   ├── review/
│   └── orchestration/
├── commands/                    # Example commands
│   ├── workflows/
│   └── utility/
├── skills/                      # Example skills
│   ├── context/
│   ├── memory/
│   ├── execution/
│   ├── compounding/
│   └── domain-expertise/        # Build your own here
├── rules/                       # Example rules
├── hooks/                       # Example hooks
│   └── hooks.json
├── templates/                   # Example templates
└── knowledge/                   # Example knowledge structure
    ├── patterns/
    ├── fixes/
    ├── decisions/
    └── anti-patterns/
```

## Getting Started

1. Copy this directory as a starting point for your plugin
2. Customize `CLAUDE.md` for your project
3. Build domain expertise skills for your technology stack
4. Adapt agents and commands to your workflows
5. Define constitutional articles for your project

## Customization Points

### Domain Expertise Skills
The `skills/domain-expertise/` directory is where you build knowledge for YOUR stack:

```
skills/domain-expertise/
├── languages/
│   └── {your-language}-expertise/
├── frameworks/
│   └── {your-framework}-expertise/
├── databases/
│   └── {your-database}-expertise/
└── practices/
    └── {your-practice}-expertise/
```

### Constitutional Articles
Define your project's immutable principles in `constitution.md`.

### Review Agents
Add or remove review agents based on what matters for your project.

## Notes

These are **examples**, not prescriptions. Adapt them to your needs.
