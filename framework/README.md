# AI-Assisted Development Framework

> [Versión en español](README.es.md)

A comprehensive framework for building AI-powered engineering environments using the 7-Layer Architecture.

## Overview

This framework provides a structured approach to building AI-assisted development environments. Whether you're using Claude Code, Codex CLI, Gemini CLI, Qwen CLI, or local models via Ollama, the underlying principles remain the same.

**Core Insight:** AI coding assistants are powerful but stateless. Without deliberate architecture, each session starts from zero, mistakes repeat, and context is wasted. This framework transforms AI tools from stateless assistants into **compounding engineering systems**.

## Directory Structure

```
framework/                                   # This directory
├── AI-ASSISTED-DEVELOPMENT-FRAMEWORK.md    # Main framework document
├── README.md                                # This file
├── CLAUDE.md                                # Context for Claude Code users
├── appendix/                                # Reference materials
│   ├── constitutional-articles.md          # Example constitutional articles
│   ├── metrics-catalog.md                  # Metrics definitions
│   └── knowledge-templates.md              # Templates for knowledge capture
├── docs/                                    # Layer deep-dives
│   ├── layer1-context-management.md
│   ├── layer2-orchestration.md
│   ├── layer3-memory-persistence.md
│   ├── layer4-execution.md
│   ├── layer6-compounding.md
│   └── layer7-measurement.md
├── templates/                               # Output structure templates
│   ├── spec-template.md
│   ├── plan-template.md
│   ├── tasks-template.md
│   ├── proposal-template.md
│   ├── constitution-template.md
│   └── knowledge-template.md
├── examples/                                # Implementation examples
│   ├── codex-cli/                          # OpenAI Codex CLI
│   ├── gemini-cli/                         # Google Gemini CLI
│   ├── qwen-cli/                           # Alibaba Qwen CLI
│   └── ollama/                             # Local models
└── diagrams/                                # Source files for diagrams
```

> **Claude Code implementation:** See `../claude-code/` for the working implementation with 24 skills, 21 agents, 4 rules, and 3 hooks.

## The 7-Layer Architecture

| Layer | Purpose |
|-------|---------|
| **L1: Context** | Manage what AI knows at any moment |
| **L2: Orchestration** | Coordinate multiple agents/tasks |
| **L3: Memory** | Persist state across sessions |
| **L4: Execution** | Govern workflows and quality |
| **L5: Integration** | Connect to external tools |
| **L6: Compounding** | Learn and improve over time |
| **L7: Measurement** | Track and optimize effectiveness |

**Key Principle:** These are infrastructure layers, not workflow steps. All layers operate simultaneously.

## Quick Start

1. **Read the Framework Document**
   - Start with `AI-ASSISTED-DEVELOPMENT-FRAMEWORK.md`
   - Chapter 1 explains the conceptual framework
   - Chapter 2 covers Claude Code implementation
   - Chapter 3 covers other tools

2. **Review the Appendix**
   - `constitutional-articles.md` - Example governance rules
   - `metrics-catalog.md` - What to measure
   - `knowledge-templates.md` - How to capture learnings

3. **Check Examples**
   - Look at `examples/{your-tool}/` for concrete implementations

## Framework vs. Recipe

This framework is intentionally **tool-agnostic** and **adaptable**:

- We explain **WHY** each layer matters
- We suggest **WHAT** components to build
- We provide **EXAMPLES** you can adapt
- We don't prescribe exact implementations

Your implementation should reflect:
- Your technology stack
- Your team's practices
- Your project's needs
- Your domain expertise

## Contributing

To extend this framework:

1. **Add domain expertise** in `examples/{tool}/skills/`
2. **Document learnings** using templates in `appendix/knowledge-templates.md`
3. **Share implementations** in the appropriate `examples/` directory

## Related Resources

- [Claude Code Documentation](https://docs.anthropic.com/claude-code)
- [OpenAI Codex](https://openai.com/codex)
- [Google Gemini](https://ai.google.dev/)
- [Alibaba Qwen](https://qwenlm.github.io/)
- [Ollama](https://ollama.ai/)

## License

[Your license here]
