# Compound - Capture Knowledge

Capture a solved problem, discovery, or learning as structured documentation. This makes future plans smarter by giving research agents a searchable knowledge base.

Optional argument: $ARGUMENTS (description of what was solved/learned)

---

## WHEN TO USE

Trigger this command:
- After fixing a non-trivial bug
- After discovering a gotcha or platform quirk
- After a workaround that took time to figure out
- After any "aha moment" worth preserving
- When the user says "that worked", "it's fixed", "finally working"

---

## Step 1: Gather Context

If no argument provided, look at:
- Recent git diff to understand what changed
- Recent conversation context for the problem and solution
- Any error messages that were encountered

Ask the user a focused question if the problem/solution isn't clear:
"What was the problem, and what fixed it?" (use AskUserQuestion)

---

## Step 2: Parallel Analysis (5 agents)

Launch ALL of these in parallel using the Task tool:

### Agent 1: Context Analyzer
```
Task(haiku): "Analyze this problem and return ONLY structured YAML frontmatter. Problem: [description]. Return format:
---
title: [concise title]
category: [one of: build-errors, test-failures, runtime-errors, performance-issues, database-issues, security-issues, ui-bugs, integration-issues, logic-errors, platform-quirks, dependency-issues, config-issues]
tags: [relevant technology tags as array]
module: [affected module/file/area]
symptom: [what the user saw/experienced]
root_cause: [underlying cause]
date: [today's date]
---"
```

### Agent 2: Solution Extractor
```
Task(haiku): "Extract the solution details for this problem. Problem: [description]. Return:
## Problem
[1-2 sentences describing what went wrong]

## Investigation
[Numbered steps of how the issue was diagnosed]

## Root Cause
[Technical explanation of why this happened]

## Solution
[Exact steps/code that fixed it]

## Code Changes
[Key code snippets, before/after if applicable]"
```

### Agent 3: Related Docs Finder
```
Task(Explore): "Search docs/solutions/ for any existing documentation related to: [problem area]. Also check project CLAUDE.md learnings section. Return a list of related doc paths and their titles for cross-referencing."
```

### Agent 4: Prevention Strategist
```
Task(haiku): "For this problem: [description]. What would prevent it from happening again? Return:
## Prevention
- [Concrete prevention strategies]

## Test Cases
- [Specific tests that would catch this]

## Warning Signs
- [How to recognize this problem early next time]"
```

### Agent 5: Category Classifier
```
Task(haiku): "Determine the best category and filename for this solution doc. Problem: [description]. Categories: build-errors, test-failures, runtime-errors, performance-issues, database-issues, security-issues, ui-bugs, integration-issues, logic-errors, platform-quirks, dependency-issues, config-issues. Return: category/YYYY-MM-DD-kebab-case-title.md"
```

**CRITICAL**: Agents return TEXT only. They do NOT write files.

---

## Step 3: Assemble the Document

Combine all agent outputs into a single structured document:

```markdown
---
title: [from Agent 1]
category: [from Agent 1]
tags: [from Agent 1]
module: [from Agent 1]
symptom: [from Agent 1]
root_cause: [from Agent 1]
date: [from Agent 1]
---

# [Title]

## Problem
[from Agent 2]

## Investigation
[from Agent 2]

## Root Cause
[from Agent 2]

## Solution
[from Agent 2]

## Code Changes
[from Agent 2]

## Prevention
[from Agent 4]

## Test Cases
[from Agent 4]

## Warning Signs
[from Agent 4]

## Related
[from Agent 3 - links to related docs]
```

---

## Step 4: Write the File

Create directory if needed and write:

```
docs/solutions/[category]/[filename].md
```

Example: `docs/solutions/build-errors/2026-02-10-eval7-cython-build-dependency.md`

---

## Step 5: Update Project CLAUDE.md

Add a one-liner to the project's CLAUDE.md learnings section:

```markdown
- YYYY-MM-DD: [symptom] → [fix] (see docs/solutions/[path])
```

If the learning is global (applies across projects), also add to `~/.claude/CLAUDE.md`.

---

## Step 6: Confirm

Tell the user:
- What was captured
- Where the file was written
- What was added to CLAUDE.md
- "This will be automatically found by /deepen-plan in future planning sessions."

---

## IMPORTANT

- Keep solution docs concise — future agents will search these, not humans
- YAML frontmatter is critical — it's how /deepen-plan finds relevant learnings
- Tags should include specific technology names (e.g., ["expo", "secure-store", "ios"])
- One problem per document. Don't bundle unrelated issues.
