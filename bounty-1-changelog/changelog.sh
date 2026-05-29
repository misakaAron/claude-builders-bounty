#!/usr/bin/env bash
# Generate a structured CHANGELOG.md from git history
# Usage: ./changelog.sh [--output CHANGELOG.md] [--since <tag>]
set -euo pipefail

OUTPUT_FILE="CHANGELOG.md"
SINCE_TAG=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        --output|-o) OUTPUT_FILE="$2"; shift 2 ;;
        --since|-s) SINCE_TAG="$2"; shift 2 ;;
        -h|--help)
            echo "Usage: ./changelog.sh [--output CHANGELOG.md] [--since <tag>]"
            echo "Generate a structured CHANGELOG from conventional commits since the last git tag."
            exit 0
            ;;
        *) echo "Unknown option: $1"; exit 1 ;;
    esac
done

# Determine the starting point
if [[ -z "$SINCE_TAG" ]]; then
    SINCE_TAG=$(git describe --tags --abbrev=0 2>/dev/null || echo "")
fi

if [[ -n "$SINCE_TAG" ]]; then
    RANGE="${SINCE_TAG}..HEAD"
    echo "📋 Generating CHANGELOG since tag: $SINCE_TAG"
else
    RANGE="HEAD"
    echo "📋 Generating CHANGELOG from all commits (no tags found)"
fi

# Current date
TODAY=$(date +%Y-%m-%d)

# Header
{
    echo "# Changelog"
    echo ""
    echo "## [$SINCE_TAG → HEAD] — $TODAY"
    echo ""
} > "$OUTPUT_FILE"

# Helper: extract commits matching a conventional commit type prefix
extract_section() {
    local prefix="$1"
    local title="$2"
    local icon="$3"

    local commits
    commits=$(git log "$RANGE" --oneline --no-merges --grep="^$prefix" 2>/dev/null || true)

    if [[ -n "$commits" ]]; then
        {
            echo "### $icon $title"
            echo ""
        } >> "$OUTPUT_FILE"

        while IFS= read -r line; do
            # Parse: <hash> <type>(<scope>): <message>
            hash=$(echo "$line" | awk '{print $1}')
            rest=$(echo "$line" | cut -d' ' -f2-)

            # Try to extract scope and message from conventional commit format
            if echo "$rest" | grep -qE '^[a-z]+(\([^)]+\))?:'; then
                scope=$(echo "$rest" | sed -E 's/^[a-z]+(\(([^)]+)\))?:.*/\2/')
                msg=$(echo "$rest" | sed -E 's/^[a-z]+(\([^)]+\))?: //')
                if [[ -n "$scope" ]]; then
                    echo "- **$scope**: $msg (\`$hash\`)" >> "$OUTPUT_FILE"
                else
                    echo "- $msg (\`$hash\`)" >> "$OUTPUT_FILE"
                fi
            else
                echo "- $rest (\`$hash\`)" >> "$OUTPUT_FILE"
            fi
        done <<< "$commits"

        echo "" >> "$OUTPUT_FILE"
    fi
}

# Detect uncategorized commits (not matching any conventional type)
extract_uncategorized() {
    local all_types="feat|fix|chore|docs|style|refactor|perf|test|build|ci|revert"
    local commits
    commits=$(git log "$RANGE" --oneline --no-merges 2>/dev/null | grep -vE "^[a-f0-9]+ ($all_types)" || true)

    if [[ -n "$commits" ]]; then
        {
            echo "### Other Changes"
            echo ""
        } >> "$OUTPUT_FILE"

        while IFS= read -r line; do
            hash=$(echo "$line" | awk '{print $1}')
            rest=$(echo "$line" | cut -d' ' -f2-)
            echo "- $rest (\`$hash\`)" >> "$OUTPUT_FILE"
        done <<< "$commits"

        echo "" >> "$OUTPUT_FILE"
    fi
}

# Extract categorized sections
extract_section "feat"   "Added"        "✨"
extract_section "fix"    "Fixed"        "🐛"
extract_section "refactor" "Changed"    "♻️"
extract_section "revert" "Removed"      "🗑️"
extract_section "perf"   "Performance"  "⚡"
extract_section "docs"   "Documentation" "📝"

# Include perf/docs under relevant sections
# (already handled above)

# Any remaining commits
extract_uncategorized

echo "✅ CHANGELOG written to $OUTPUT_FILE"

# Print stats
ADDED=$(grep -c "^### ✨ Added" "$OUTPUT_FILE" 2>/dev/null || echo 0)
FIXED=$(grep -c "^### 🐛 Fixed" "$OUTPUT_FILE" 2>/dev/null || echo 0)
CHANGED=$(grep -c "^### ♻️ Changed" "$OUTPUT_FILE" 2>/dev/null || echo 0)
REMOVED=$(grep -c "^### 🗑️ Removed" "$OUTPUT_FILE" 2>/dev/null || echo 0)
echo "   Added: $ADDED section(s), Fixed: $FIXED, Changed: $CHANGED, Removed: $REMOVED"
