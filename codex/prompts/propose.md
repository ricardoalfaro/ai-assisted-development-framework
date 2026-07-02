# Codex Prompt: Propose

Use this for changes to an existing system.

## Instruction

Read `.codex/context.md`, inspect the relevant code, and write a change proposal before implementation.

Create or update:

```text
specs/<change-name>/proposal.md
```

## Proposal Contents

- current behavior
- desired behavior
- affected files or modules
- risks
- migration needs
- testing strategy
- rollback notes
- open questions

## Rule

Prefer a small, reversible change unless there is a clear reason for a broader refactor.
