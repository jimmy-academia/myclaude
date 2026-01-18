# Git Workflow Rules

## Commit Messages
Write meaningful commit messages that describe WHAT changed and WHY.

Bad examples (avoid these):
- "just another push for progress"
- "just another commitment to greatness"
- "fix"
- "update"
- "changes"

Good examples:
- "Add beam search optimization to VETO scheme"
- "Fix token counting overflow in LLM router"
- "Refactor method registry to support defense mode"

## Commit Message Format
```
<type>: <short description>

[optional body explaining WHY]
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `refactor`: Code change that doesn't fix bug or add feature
- `docs`: Documentation only
- `test`: Adding or fixing tests
- `perf`: Performance improvement
- `chore`: Maintenance tasks

## Before Committing
1. Run tests if they exist (`pytest`)
2. Check for uncommitted debug code (`print`, `breakpoint`, etc.)
3. Review the diff to ensure only intended changes are included
