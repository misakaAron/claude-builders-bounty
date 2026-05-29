# CHANGELOG Generator

Auto-generates structured `CHANGELOG.md` from git history using Conventional Commits.

## Setup (3 steps)

```bash
# 1. Copy the script to your project
cp changelog.sh /path/to/your-project/

# 2. Make it executable
chmod +x /path/to/your-project/changelog.sh

# 3. Run it
cd /path/to/your-project && bash changelog.sh
```

## How It Works

- Finds the latest git tag as starting point
- Extracts all non-merge commits since that tag
- Auto-categorizes commits based on Conventional Commits prefixes:
  - `feat:` → Added
  - `fix:` → Fixed
  - `refactor:` → Changed
  - `revert:` → Removed
  - `perf:` → Performance
  - `docs:` → Documentation
- Remaining commits go under "Other Changes"
- Outputs a structured `CHANGELOG.md` with scope, message, and commit hash

## Options

```bash
bash changelog.sh                           # Default: since last tag → CHANGELOG.md
bash changelog.sh --output RELEASE.md       # Custom filename
bash changelog.sh --since v1.0.0            # Start from specific tag
```

## Requires

- Git
- Bash 4+
