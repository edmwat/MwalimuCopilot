# MwalimuCopilot

<!-- Keep this file under 200 lines. It loads on EVERY prompt.
     Global rules only — put domain workflows in .claude/skills/,
     enforcement in hooks, and delegated roles in .claude/agents/. -->

## Project

TODO: One paragraph — what this is, the stack, and the architecture in brief.

## Commands

```
Build:  TODO
Test:   TODO (single test: TODO)
Lint:   TODO
Run:    TODO
```

## Conventions

- TODO: language/style rules (e.g. strict types, no default exports)
- Commit format: type(scope): description  (feat / fix / chore / docs / refactor)
- Never commit secrets; .env files are gitignored — keep it that way

## Workflow

- Non-trivial changes: explore and plan first (plan mode), then implement
- Show evidence of success (test output, command results), don't just assert it
- Delegate codebase research to the `researcher` agent to keep context clean
- Before merging significant work, run the `code-reviewer` agent on the diff
