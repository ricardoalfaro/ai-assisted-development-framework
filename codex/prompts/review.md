# Codex Prompt: Review

Use this after implementation or before opening a PR.

## Instruction

Review the current changes as a senior engineer. Prioritize real bugs and risks over style preferences.

## Checklist

- requirements satisfied
- tests cover changed behavior
- no obvious regressions
- error handling is adequate
- security and privacy risks considered
- performance is reasonable
- code follows local patterns
- no unnecessary abstraction
- docs or knowledge updated when useful

## Output Format

Start with findings ordered by severity. Include file and line references when possible.

If there are no findings, say that clearly and mention any residual test gaps.
