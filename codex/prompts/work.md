# Codex Prompt: Work

Use this to implement from `tasks.md`.

## Instruction

Read `.codex/context.md`, the relevant spec/proposal, plan and tasks. Pick exactly one pending task, mark it in progress, implement it, verify it, then mark it complete.

## Working Rules

- Keep changes scoped to the task.
- Follow existing repo patterns.
- Write or update tests when the task changes behavior.
- Run the narrowest useful verification first.
- Run broader verification before finishing a larger change.
- If verification is unavailable, document the reason.

## Stop Conditions

Stop and ask the user when:

- the task conflicts with the spec
- implementation requires a product decision
- a destructive migration is needed
- credentials or external permissions are required

## Completion Note

Report:

- task completed
- files changed
- verification run
- remaining tasks
