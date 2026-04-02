# Contributing

Thanks for your interest in contributing to the AI-Assisted Development Framework.

## How to Contribute

### Reporting Issues

Open an issue on [GitHub](https://github.com/rodhappi/ai-assisted-development-framework/issues) with:

- A clear description of the problem or suggestion
- Steps to reproduce (if it's a bug)
- Which part of the repo is affected (`framework/`, `claude-code/`, `scripts/`)

### Submitting Changes

1. Fork the repository
2. Create a branch from `main`
3. Make your changes
4. Test locally (see below)
5. Open a pull request with a clear description of what you changed and why

### What to Edit

| Want to change... | Edit in... | Notes |
|---|---|---|
| Framework theory, layers, docs | `framework/` | Tool-agnostic content |
| Claude Code skills, agents, hooks, rules | `claude-code/` | Development source |
| Build tooling | `scripts/` | Plugin assembly |
| Plugin | **Don't edit directly** | Edit sources above, then rebuild |

The `claude-code-plugin/` directory is a build artifact. After editing `claude-code/` or `framework/`, rebuild:

```bash
./scripts/build-plugin.sh
```

### Testing Locally

- **Framework changes:** Review the markdown renders correctly and cross-references are valid
- **Claude Code changes:** Open `claude-code/` as your project directory in Claude Code and test the affected skills/agents
- **Plugin changes:** Rebuild with `./scripts/build-plugin.sh`, install the plugin, and verify with `/help-ai-assisted-dev`

## Guidelines

- Keep documentation concise — link to details rather than embedding everything
- Follow existing file naming conventions (kebab-case)
- One concern per file — don't expand existing files when a new skill or agent is more appropriate
- If adding a new component, update the relevant README and inventory

## License

By contributing, you agree that your contributions will be licensed under the [MIT License](LICENSE).
