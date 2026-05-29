# CHANGELOG Generator Skill

Automatically generates a structured `CHANGELOG.md` from the project's git history.

## Usage

```
/generate-changelog
```

Or directly:

```bash
bash changelog.sh
```

## Options

| Flag | Description |
|------|-------------|
| `--output CHANGELOG.md` | Output file (default: `CHANGELOG.md`) |
| `--since v1.0.0` | Start from a specific tag (default: last tag) |

## How It Works

1. Finds the latest git tag as the starting point
2. Extracts all commits since that tag
3. Auto-categorizes based on Conventional Commits prefixes:
   - `feat:` → **Added**
   - `fix:` → **Fixed**
   - `refactor:` → **Changed**
   - `revert:` → **Removed**
   - `perf:` → **Performance**
   - `docs:` → **Documentation**
4. Uncategorized commits go under **Other Changes**
5. Outputs a structured `CHANGELOG.md`

## Example Output

```markdown
# Changelog

## [v1.2.0 → HEAD] — 2026-05-29

### ✨ Added

- **auth**: OAuth2 login support (`a1b2c3d`)
- Dark mode toggle (`e4f5g6h`)

### 🐛 Fixed

- Pagination off-by-one error (`i7j8k9l`)

### ♻️ Changed

- **api**: Migrated to async handlers (`m0n1o2p`)
```
