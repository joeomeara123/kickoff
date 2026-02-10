# Commit, Push, and Create PR

Fast workflow for shipping code. Uses pre-computed git info to avoid back-and-forth.

## Pre-computed Context

```bash
# Git status summary
echo "=== GIT STATUS ==="
git status --short

# Recent commits for style reference
echo -e "\n=== RECENT COMMITS ==="
git log --oneline -5

# Current branch
echo -e "\n=== BRANCH INFO ==="
BRANCH=$(git branch --show-current)
echo "Current branch: $BRANCH"

# Check if tracking remote
git rev-parse --abbrev-ref --symbolic-full-name @{u} 2>/dev/null && echo "Has upstream" || echo "No upstream set"

# Diff stats
echo -e "\n=== CHANGES SUMMARY ==="
git diff --stat HEAD 2>/dev/null || git diff --stat --cached
```

## Workflow

Based on the pre-computed info above:

### 1. Stage Changes
```bash
git add -A
```

### 2. Create Commit
- Match the commit style from recent commits
- Write a clear, concise message
- Format: `<type>: <description>`
- Add Co-Authored-By

### 3. Push
```bash
git push -u origin HEAD
```

### 4. Create PR
```bash
gh pr create --fill
```

Or with custom title/body if needed.

## Output

Return the PR URL.
