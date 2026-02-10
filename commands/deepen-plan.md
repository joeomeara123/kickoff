# Deepen Plan

Enhance an existing plan with parallel research agents. Takes a plan file path as argument: $ARGUMENTS

If no argument provided, look for the most recent plan in `docs/plans/` or ask the user which plan to deepen.

## CRITICAL RULE: NEVER CODE. Only research and enhance the plan.

---

## Step 1: Parse the Plan

Read the plan file completely. Extract:
- Every section heading and its content
- Technologies and frameworks mentioned
- Domain areas (auth, payments, database, UI, etc.)
- External services or APIs referenced
- Architecture patterns described

---

## Step 2: Launch Parallel Research Agents

For EACH major section in the plan, spawn research agents in parallel using the Task tool:

### 2a: Codebase Research (always)
```
Task(Explore): "Research the existing codebase for patterns, conventions, and reusable code related to: [section topic]. Look for similar implementations, shared utilities, established patterns. Report: file paths, patterns found, code that can be reused."
```

### 2b: Documentation Research (always)
For each technology/framework mentioned in the plan:
```
Use Context7 MCP (resolve-library-id then query-docs) to fetch current documentation for: [technology] specifically about [what this section needs]
```

### 2c: Solutions/Learnings Research (if docs/solutions/ exists)
```
Task(Explore): "Search docs/solutions/ for any past learnings related to: [section topic]. Check YAML frontmatter for matching categories, tags, modules. Report relevant solutions with file paths."
```

### 2d: External Best Practices (for high-risk sections only)
High-risk = security, payments, authentication, data migrations, performance-critical paths
```
Task(general-purpose): "Research current best practices for: [high-risk topic]. Use WebSearch to find authoritative sources. Report: best practices, common pitfalls, recommended patterns with source URLs."
```

### 2e: Skill Matching (always)
```
Task(Explore): "Scan ~/.claude/skills/ for any skills relevant to: [plan topic]. Read each SKILL.md and report which skills could help with implementation and how."
```

**IMPORTANT**: Launch ALL research agents in parallel. Do NOT wait for one before starting another. 10-20 parallel agents is fine.

---

## Step 3: Run Review Agents Against the Plan

Spawn these review agents in parallel against the plan document:

```
Task(general-purpose): "Review this plan for SECURITY risks. Check for: missing auth, exposed secrets, injection vectors, insecure defaults. Plan content: [plan text]"

Task(general-purpose): "Review this plan for PERFORMANCE risks. Check for: N+1 queries, missing indexes, large payloads, unnecessary re-renders, missing caching. Plan content: [plan text]"

Task(general-purpose): "Review this plan for MISSING EDGE CASES. Check for: error states, empty states, race conditions, concurrent access, network failures, data validation gaps. Plan content: [plan text]"

Task(general-purpose): "Review this plan for SCOPE CREEP and OVER-ENGINEERING. Check for: unnecessary abstractions, premature optimization, features not requested, complexity that could be simpler. Plan content: [plan text]"
```

---

## Step 4: Synthesize and Enhance

Collect ALL results from research and review agents. For each plan section:

1. **Deduplicate** findings across agents
2. **Prioritize** by relevance and impact
3. **Group** by section

Then rewrite the plan with enhancements:

### For each section, add a "Research Insights" subsection:

```markdown
### [Original Section]
[Original content preserved]

#### Research Insights
- **Best Practices**: [from documentation and external research]
- **Existing Patterns**: [from codebase research, with file paths]
- **Past Learnings**: [from docs/solutions/, with references]
- **Edge Cases**: [from review agents]
- **Risks Identified**: [from security/performance review]
- **Relevant Skills**: [skills that can help during implementation]
```

### Add new sections if missing:
- **Migration Strategy** (if data changes involved)
- **Rollback Plan** (for risky changes)
- **Testing Matrix** (specific test cases per section)

---

## Step 5: Write Enhanced Plan

Overwrite the original plan file with the enhanced version. Add a header noting it was deepened:

```markdown
<!-- Plan deepened on [date] with [N] research agents -->
```

---

## Step 6: Present Options

After deepening, ask the user:
1. Review and refine further
2. Start implementation with `/kickoff` or `/workflows:work`
3. Run `/review` against the plan for additional scrutiny
4. Done for now

---

## When NOT to Deepen
- Simple bug fixes (plan is already clear enough)
- Plans with fewer than 3 sections (not worth the overhead)
- When the user says "just do it"
