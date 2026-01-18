---
name: registry-pattern
description: Registry/factory pattern expertise. Use when adding new methods, schemes, benchmarks, or other pluggable components to a codebase that uses registry dictionaries.
allowed-tools: Read, Edit, Write, Grep, Glob
---

# Registry Pattern Skill

## Identifying Registry Patterns

Look for dictionaries mapping names to classes:

```python
# Common naming conventions
METHOD_REGISTRY = {...}
SCHEME_REGISTRY = {...}
BENCHMARK_REGISTRY = {...}
HANDLER_REGISTRY = {...}
```

And factory functions:
```python
def get_method(name, **kwargs):
    return METHOD_REGISTRY[name](**kwargs)
```

## Adding New Components

### Step 1: Find the Base Class
```bash
# Search for abstract base class
grep -r "class Base" --include="*.py"
grep -r "ABC" --include="*.py"
```

### Step 2: Create New Component
```python
# my_component.py
from .base import BaseComponent

class MyComponent(BaseComponent):
    name = "my_component"

    def __init__(self, **kwargs):
        super().__init__(**kwargs)

    # Implement required abstract methods
    def required_method(self):
        pass
```

### Step 3: Register Component
```python
# __init__.py
from .my_component import MyComponent

COMPONENT_REGISTRY = {
    ...,
    "my_component": MyComponent,
}
```

## Common Variations

### With Metadata
```python
REGISTRY = {
    "name": (Class, supports_feature, default_config),
}
```

### With Lazy Loading
```python
REGISTRY = {
    "name": "module.path:ClassName",
}

def get(name):
    path = REGISTRY[name]
    module, cls = path.rsplit(":", 1)
    return getattr(importlib.import_module(module), cls)
```

## Checklist for Adding Components

- [ ] Base class identified and understood
- [ ] All abstract methods implemented
- [ ] Component registered in registry
- [ ] Imports added to __init__.py
- [ ] Tested with factory function
