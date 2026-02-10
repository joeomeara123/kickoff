# Ship: Commit, Push, and Create PR

Complete the shipping workflow in one command. Optional: $ARGUMENTS for PR title/description hints.

## Pre-flight Checks

1. **Verify first** - Run `/verify` checks (build, lint, tests)
2. **If any fail** - Stop and fix before shipping

## If All Checks Pass

### 1. Stage Changes
```bash
git add -A
```

### 2. Review What's Being Committed
```bash
git status
git diff --staged --stat
```

### 3. Create Commit
- Analyze the staged changes
- Write a clear, concise commit message
- Format: `<type>: <description>` (feat, fix, refactor, docs, test, chore)
- Include Co-Authored-By

### 4. Push to Remote
```bash
git push -u origin HEAD
```

### 5. Create Pull Request
```bash
gh pr create --title "<title>" --body "<body>"
```

PR body should include:
- Summary of changes (2-3 bullets)
- Test plan / verification done
- Any notes for reviewers

## Output

Return the PR URL so user can review it.

## Safety

- Never force push to main/master
- Always run verification before shipping
- If no remote configured, ask user first
