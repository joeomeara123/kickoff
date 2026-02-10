# Verify Implementation

Run comprehensive verification on the current codebase or recent changes.

## Verification Checklist

### 1. Build Check
```bash
# Detect and run appropriate build command
npm run build || bun run build || python -m build || echo "No build configured"
```

### 2. Lint Check
```bash
# Run linting
npm run lint || bun run lint || ruff check . || echo "No linter configured"
```

### 3. Type Check (if applicable)
```bash
# TypeScript type checking
npx tsc --noEmit || echo "No TypeScript configured"
```

### 4. Test Suite
```bash
# Run tests
npm test || bun test || pytest || echo "No tests configured"
```

### 5. Visual Verification (for UI projects)
- Start dev server if not running
- Take screenshot or describe current state
- Compare against expected behavior

## Report Format

Provide a summary:
- PASS/FAIL for each check
- Any warnings or issues found
- Suggested fixes if failures occurred

## If All Pass
Confirm: "All verifications passed. Ready to commit."

## If Any Fail
List failures and ask: "Want me to fix these issues?"
