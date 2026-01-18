---
paths:
  - "**/*.py"
  - "**/pyproject.toml"
  - "**/requirements.txt"
---

# Python Research Project Rules

## Package Management
- This project uses **UV** for package management
- Use `uv pip install` instead of `pip install`
- Use `uv add` to add dependencies to pyproject.toml

## Virtual Environment
- Always check if `.venv/` exists before running Python
- Activate with `source .venv/bin/activate`

## Code Style
- Use type hints for function signatures
- Use docstrings for public functions
- Follow existing patterns in the codebase

## Protected Directories
- NEVER delete `results/`, `output/`, `logs/`, `data/` directories
- NEVER use `rm -rf` on any directory containing experiment data
- Always ask before modifying files in these directories

## Testing
- Run `pytest` before committing changes
- Check for type errors with existing tooling

## Registry Patterns
When you see a pattern like:
```python
SOMETHING_REGISTRY = {
    "name": Class,
}
```
This is a factory pattern. To add new items:
1. Create a new file with the class
2. Register it in the registry dictionary
3. The class should extend the base class
