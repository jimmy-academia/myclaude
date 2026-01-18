# Protected Directories

## NEVER Delete These Directories

Research projects typically have directories that contain irreplaceable experiment data:

- `results/` - Experiment results and benchmarks
- `output/` - Trained models and generated artifacts
- `logs/` - Experiment logs and checkpoints
- `data/` - Datasets and preprocessed data

## Dangerous Commands - ALWAYS ASK FIRST

Never run these without explicit user confirmation:

- `rm -rf results/`
- `rm -rf output/`
- `rm -rf data/`
- `rm -rf logs/`
- `git clean -fd` (removes untracked files)
- Any command that deletes `.jsonl`, `.json`, `.csv` result files

## Safe Operations

- `results/dev/` or `output/dev/` - Development directories are safe to clean (usually gitignored)
- Creating new runs is always safe
- Reading/analyzing results is safe

## Development vs Production Mode

Many projects use a `--dev` flag to write to safe directories:

```bash
# Safe: writes to results/dev/ (gitignored)
python main.py --dev --experiment foo

# Careful: writes to results/ (git-tracked)
python main.py --experiment foo
```

When running experiments, prefer `--dev` mode unless intentionally creating final results.
