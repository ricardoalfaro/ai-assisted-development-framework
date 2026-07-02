# Codex Prompt: Specify

Use this when a feature or change is not trivial.

## Instruction

Read `.codex/context.md` if it exists. Then turn the user's request into a concise specification before implementation.

Create or update:

```text
specs/<feature-name>/spec.md
```

## Output

The spec should include:

- problem
- goal
- non-goals
- users
- requirements
- edge cases
- acceptance criteria
- open questions

Mark unclear items as:

```text
[NEEDS CLARIFICATION]
```

## Rule

Do not implement during this phase unless the user explicitly asks to skip planning.
