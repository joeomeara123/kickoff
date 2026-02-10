# Review - Multi-Agent Code Review

Run a comprehensive parallel code review with specialized agents. Target: $ARGUMENTS

If no argument: review staged/unstaged changes. If argument is a PR number or branch: review that.

---

## Step 1: Determine Review Target

Check what to review:
1. If `$ARGUMENTS` is a PR number → `gh pr diff $ARGUMENTS`
2. If `$ARGUMENTS` is a branch name → `git diff main...$ARGUMENTS`
3. If `$ARGUMENTS` is a file path → review that file
4. If empty → `git diff` (staged + unstaged changes)

Gather the full diff and list of changed files.

---

## Step 2: Context Gathering

In parallel:
- Read all changed files in full (not just the diff — reviewers need context)
- Check git log for recent commits on these files
- Read project CLAUDE.md for conventions

---

## Step 3: Launch the Review Army

Spawn ALL of these agents in parallel using the Task tool. Each agent gets the FULL diff and changed file contents.

### Core Reviewers (always run)

```
Task(code-reviewer): "SECURITY REVIEW — Check for: injection vulnerabilities (SQL, XSS, command), authentication/authorization gaps, exposed secrets or credentials, insecure defaults, missing input validation at system boundaries. Diff: [diff]. Files: [file contents]"

Task(code-reviewer): "PERFORMANCE REVIEW — Check for: N+1 queries, unnecessary re-renders, missing memoization, large bundle imports, unindexed database queries, missing pagination, synchronous operations that should be async. Diff: [diff]. Files: [file contents]"

Task(code-reviewer): "ERROR HANDLING REVIEW — Check for: unhandled promise rejections, missing try/catch at API boundaries, poor error messages, swallowed errors, missing error states in UI, no fallback for failed network requests. Diff: [diff]. Files: [file contents]"

Task(code-reviewer): "CODE QUALITY REVIEW — Check for: functions too long (>30 lines), too many parameters (>4), deep nesting (>3 levels), unclear naming, dead code, unused imports, duplicate logic, magic numbers. Diff: [diff]. Files: [file contents]"

Task(code-reviewer): "SIMPLICITY REVIEW — Check for: over-engineering, premature abstraction, unnecessary generalization, added complexity beyond what was requested, feature flags for one-time changes, backwards-compatibility shims that aren't needed. Diff: [diff]. Files: [file contents]"
```

### Conditional Reviewers (based on changed files)

**If database migrations exist:**
```
Task(code-reviewer): "DATA MIGRATION REVIEW — Check for: missing rollback plan, data loss risk, long-running locks, missing indexes, schema drift from models, unsafe default values on existing columns. Diff: [diff]"
```

**If UI/frontend files changed:**
```
Task(code-reviewer): "ACCESSIBILITY & UX REVIEW — Check for: missing aria labels, poor color contrast, keyboard navigation gaps, missing loading states, missing empty states, touch target sizes (mobile), responsive breakpoint issues. Diff: [diff]. Files: [file contents]"
```

**If API endpoints changed:**
```
Task(code-reviewer): "API REVIEW — Check for: missing rate limiting, missing input validation, inconsistent error response format, missing pagination, breaking changes to existing consumers, missing authentication on new endpoints. Diff: [diff]"
```

**If deployment/CI files changed:**
```
Task(code-reviewer): "DEPLOYMENT REVIEW — Check for: missing environment variables, hardcoded URLs, missing health checks, no rollback strategy, secrets in config files, missing build steps. Diff: [diff]"
```

**If tests changed or should have been added:**
```
Task(code-reviewer): "TEST COVERAGE REVIEW — Check for: missing test cases for new functionality, tests that don't actually assert anything meaningful, missing edge case tests, flaky test patterns (timing, order-dependent), missing integration tests for API changes. Diff: [diff]"
```

---

## Step 4: Synthesize Findings

Collect all agent results. Categorize findings by severity:

### P1 — Must Fix (blocks shipping)
- Security vulnerabilities
- Data loss risk
- Breaking changes without migration
- Missing error handling at system boundaries

### P2 — Should Fix (high value)
- Performance issues with measurable impact
- Missing tests for critical paths
- Accessibility violations
- Poor error messages for user-facing features

### P3 — Consider (nice to have)
- Code style improvements
- Minor refactoring opportunities
- Documentation gaps
- Simplification suggestions

---

## Step 5: Present Report

Format the report clearly:

```markdown
# Code Review Report

## Summary
- **Files reviewed**: [count]
- **Agents deployed**: [count]
- **Findings**: [P1 count] critical, [P2 count] important, [P3 count] suggestions

## P1 — Must Fix
### [Finding title]
**Agent**: [which agent found this]
**File**: [file:line]
**Issue**: [description]
**Suggested fix**: [specific fix]

## P2 — Should Fix
...

## P3 — Consider
...
```

---

## Step 6: Ask User

After presenting the report:

1. **Fix P1 issues now** — "Want me to fix the [N] critical issues?"
2. **Fix P1 + P2** — "Want me to fix all important issues?"
3. **Fix everything** — "Want me to address all findings?"
4. **Just the report** — "No fixes needed, thanks for the review"

If fixing, address issues in severity order (P1 first), commit fixes separately from feature code.

---

## CONFIDENCE FILTER

Only report findings where the agent has HIGH confidence. Suppress:
- Style nitpicks that are purely preference
- "Consider using X instead of Y" without clear benefit
- Theoretical issues that can't actually occur given the code
- Findings that contradict the project's CLAUDE.md conventions
