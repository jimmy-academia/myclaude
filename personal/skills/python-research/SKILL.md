---
name: python-research
description: Python ML/research project expertise. Use when working with Python research codebases, ML experiments, LLM integrations, or scientific computing. Triggers on experiment runs, benchmark evaluations, method implementations.
allowed-tools: Read, Bash, Edit, Write, Grep, Glob
---

# Python Research Project Skill

## Common Patterns

### Registry/Factory Pattern
Many research projects use registries to manage pluggable components:

```python
# Registry definition
METHOD_REGISTRY = {
    "method_name": MethodClass,
}

def get_method(name):
    return METHOD_REGISTRY[name]()
```

To add new components:
1. Create class extending base class
2. Add entry to registry dictionary
3. Implement required abstract methods

### Async Evaluation Pattern
Research projects often evaluate many samples concurrently:

```python
import asyncio
from asyncio import Semaphore

async def evaluate_batch(items, max_concurrent=10):
    sem = Semaphore(max_concurrent)
    async def eval_one(item):
        async with sem:
            return await evaluate(item)
    return await asyncio.gather(*[eval_one(i) for i in items])
```

### LLM Integration Pattern
Common pattern for LLM calls with retry:

```python
from tenacity import retry, stop_after_attempt, wait_exponential

@retry(stop=stop_after_attempt(3), wait=wait_exponential(min=1, max=10))
async def call_llm(prompt, model="gpt-4"):
    # API call here
    pass
```

## Debugging Tips

### Token/Cost Issues
- Check token counting utilities
- Look for `usage.py` or similar
- Verify model context limits

### Async Issues
- Check for missing `await`
- Verify semaphore limits
- Look for race conditions in shared state

### Results Issues
- Check output directory structure
- Verify config.json is saved
- Check for silent failures in try/except blocks

## Common Commands

```bash
# Quick test
python main.py --quick_test  # or similar flag

# Debug mode
python main.py --debug

# Force re-run
python main.py --force  # or --train, --force_eval
```
