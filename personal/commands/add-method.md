---
description: Add a new method/scheme to a registry-based codebase
allowed-tools: Read, Write, Edit, Grep, Glob
---

# Add New Method/Scheme

## Discovery

First, I'll find the registry pattern in this codebase:

Registry files: !`find . -name "__init__.py" -exec grep -l "REGISTRY" {} \; 2>/dev/null | head -5`

## Process

1. Identify the base class and required methods
2. Create the new method file
3. Implement required abstract methods
4. Register in the registry
5. Test the new method

What would you like to name the new method, and what should it do?
