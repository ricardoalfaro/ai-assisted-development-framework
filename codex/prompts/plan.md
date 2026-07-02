# Codex Prompt: Plan

Use this after a spec or proposal exists.

## Instruction

Read:

```text
.codex/context.md
specs/<feature-name>/spec.md
specs/<feature-name>/proposal.md
```

Only read the files that exist and are relevant.

Create:

```text
specs/<feature-name>/plan.md
specs/<feature-name>/tasks.md
```

## Plan Contents

- chosen approach
- alternatives considered
- files likely to change
- data model or API changes
- test plan
- rollout or verification plan

## Task Rules

Tasks must be:

- small
- ordered
- independently verifiable
- limited to one active task at a time

Use statuses:

```text
- [ ] pending
- [~] in progress
- [x] complete
- [!] blocked
```
