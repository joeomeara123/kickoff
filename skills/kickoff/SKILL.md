---
name: kickoff
description: Structured project kickoff workflow. Takes any idea, plans it thoroughly, designs an agent team, then executes. Use when starting a new project, feature, or tackling a significant fix.
user_invocable: true
---

# Kickoff - Brainstorm, Plan, Deepen, Design Team, Execute, Review, Compound

You are running the Kickoff workflow. This is a structured pipeline that takes ANY idea (new project, feature, bug fix, refactor) and turns it into a coordinated agent team execution with comprehensive review and knowledge capture.

IMPORTANT: Do NOT skip phases. Do NOT start coding until Phase 3. The quality comes from the planning. Remember: **80% planning + review, 20% execution**.

---

## Phase 0: BRAINSTORM (Optional — when the idea is fuzzy)

**Skip this phase if** the user has a clear, specific request. Use it when the idea is vague or has multiple valid approaches.

### When to brainstorm:
- "I want to build something that..." (fuzzy goal)
- "We need to improve..." (unclear scope)
- Multiple valid approaches exist and user hasn't chosen

### How to brainstorm:
1. Ask ONE clarifying question at a time using AskUserQuestion (multiple choice when natural)
2. Propose 2-3 concrete approaches with pros/cons — lead with your recommendation, apply YAGNI
3. Research lightly: spawn a quick Explore agent to check existing codebase patterns
4. Capture the outcome in `docs/brainstorms/YYYY-MM-DD-<topic>.md`
5. Once direction is clear, proceed to Phase 1

### What NOT to do:
- Don't turn brainstorm into a 20-question interrogation
- Don't research extensively — that's Phase 1.5's job
- Don't propose architectures yet — just clarify WHAT, not HOW

---

## Phase 1: DEEP PLAN (You + Joe together)

### Step 1.1: Understand the Idea
Ask Joe focused clarifying questions. Do NOT assume anything. Cover:
- **What**: What exactly should this do? What's the end state?
- **Why**: What problem does this solve? Who benefits?
- **Where**: What project/repo does this live in? New or existing codebase?
- **Constraints**: Timeline pressure? Tech stack preferences? Must-haves vs nice-to-haves?

Use AskUserQuestion with structured options when there are clear choices. Keep questions batched (2-3 at a time max, not one-by-one).

### Step 1.2: Research the Landscape
Before proposing anything:
- If existing project: Use Explore agent to deeply understand the codebase architecture, patterns, and conventions
- If new project: Research relevant tech stack docs via Context7, check for similar projects
- **Search docs/solutions/**: If the project has a `docs/solutions/` directory, search it for relevant past learnings
- Identify potential gotchas, dependencies, and risks

### Step 1.3: Create the Plan
Enter Plan Mode and create a comprehensive plan that includes:

```markdown
# [Project/Feature Name] - Plan

## Objective
[1-2 sentences: what we're building and why]

## Architecture Overview
[High-level design, key components, data flow]

## Work Breakdown
[Numbered list of discrete work units, each should be independently completable]

1. **[Unit Name]** - [Description, ~estimated complexity: small/medium/large]
   - Files: [which files created/modified]
   - Dependencies: [what this needs from other units]
   - Verification: [how we know it's done]

2. ...

## Tech Stack & Decisions
[Key technology choices and WHY]

## Risks & Mitigations
[What could go wrong, how we handle it]

## Verification Strategy
[How we prove the whole thing works end-to-end]
```

Save the plan to `docs/plans/YYYY-MM-DD-<type>-<name>-plan.md`.

Present the plan to Joe. Iterate until he approves. Do NOT proceed until explicit approval.

---

## Phase 1.5: DEEPEN PLAN (Parallel research enhancement)

**After plan approval, BEFORE team design.** This is the biggest quality multiplier.

Ask Joe: "Want me to deepen this plan with parallel research agents? This spawns 10-20 agents to research every section with documentation, best practices, codebase patterns, and past learnings. Takes ~60 seconds but dramatically improves implementation quality."

If yes, run `/deepen-plan` against the plan file. This will:
1. Spawn research agents for every section (codebase patterns, Context7 docs, past solutions)
2. Run review agents against the plan (security, performance, edge cases, over-engineering)
3. Enhance each section with "Research Insights" subsections
4. Add missing considerations (migration strategy, rollback plan, testing matrix)

If Joe declines, skip to Phase 2.

---

## Phase 2: DESIGN THE AGENT TEAM

Once the plan is approved (and optionally deepened), design the agent team. Present this to Joe for approval:

### Step 2.1: Identify Roles
Based on the work breakdown, determine:
- How many teammates are needed (usually 2-5, don't over-do it)
- What each teammate owns (clear file/module boundaries - NO overlapping files)
- What model each should use (Opus for complex architecture, Sonnet for straightforward implementation, Haiku for simple tasks)

### Step 2.2: Assign Tools & MCP Servers per Agent

**CRITICAL**: Each agent needs the right tools to do their job. For every teammate, determine:

1. **Which MCP servers does this agent need?**
   - UI work → `ios-simulator-mcp` (Expo), `playwright` (web)
   - iOS native builds → `XcodeBuildMCP`
   - Framework docs → `context7`
   - Browser testing → `playwright`

2. **Which CLI tools does this agent need?**
   - Python projects → `pytest`, `ruff`, `pip`
   - Node/TS projects → `npm`, `npx tsc`, `bun`
   - API testing → `curl`, `httpie`
   - Git operations → `git`, `gh`

3. **Are all required tools installed?**
   If an MCP server or tool is NOT currently installed, add it to the plan as a **prerequisite step** and flag it to Joe:
   ```
   ⚠️ Manual setup required before execution:
   - [ ] Install ios-simulator-mcp: `claude mcp add ios-simulator-mcp -- npx -y ios-simulator-mcp@latest`
   - [ ] Install XcodeBuildMCP: `claude mcp add XcodeBuildMCP -- npx -y xcodebuildmcp@latest`
   - [ ] Install dependency: `pip install eval7`
   ```

4. **Include tool instructions in each agent's spawn prompt.**
   Don't assume agents know which MCP tools are available. Explicitly tell them:
   "You have access to `ios-simulator-mcp` for screenshots. Use `mcp__ios-simulator-mcp__screenshot` to verify UI changes."

### Step 2.3: Define Communication Pattern
Specify:
- Which teammates need to coordinate with each other
- What information flows between them
- Task dependencies (what blocks what)
- When the lead should check in vs let them run

### Step 2.4: Present the Team Design

**Always use Swarm execution** — agents self-organize from a shared task pool for maximum parallelism.

```markdown
# Agent Team Design

## Team: [name]
**Execution mode**: Swarm
**Lead role**: Coordinator - breaks down work, assigns tasks, synthesizes results

### Teammates

| # | Name | Role | Model | Owns | Tools/MCPs | Depends On |
|---|------|------|-------|------|------------|------------|
| 1 | [name] | [role] | [model] | [files/modules] | [tools needed] | [teammate #s or "none"] |
| 2 | ... | ... | ... | ... | ... | ... |

### Prerequisites (manual setup needed)
- [ ] [Any MCP servers to install]
- [ ] [Any dependencies to install]
- [ ] [Any env vars to set]

### Communication Plan
- [teammate] sends [what] to [teammate] when [trigger]
- ...

### Task Sequence
1. [First tasks that can run in parallel]
2. [Tasks that depend on #1]
3. [Final integration/verification tasks]

### Verification
- Each teammate verifies their own work via [method]
- Lead runs final integration check via [method]
- Visual verification via [MCP/screenshot method if applicable]
```

Wait for Joe's approval before proceeding.

---

## Phase 3: EXECUTE

Ask Joe: **"Are you staying to monitor, or should I set up Ralph so this runs overnight?"**

---

### Option A: Swarm Execution (Joe is present)
Agents self-organize from a shared task pool. Joe monitors and guides.

#### Step 3.0: Prerequisites
Run any manual setup flagged in Phase 2 (MCP installs, dependencies, env vars).
Confirm with Joe that all prerequisites are complete before spawning agents.

#### Step 3.1: Create the Team
Use TeamCreate to set up the swarm team.

#### Step 3.2: Create All Tasks
Use TaskCreate to create every task from the work breakdown. Set up dependencies with addBlockedBy/addBlocks. Tasks go into a shared pool — agents grab them as they become unblocked.

#### Step 3.3: Spawn Teammates
Spawn each teammate with a detailed prompt that includes:
- Their specific role and what they own
- The full plan context they need (include the plan file path)
- Their verification criteria
- **Their assigned tools/MCPs** — explicitly list what's available to them
- Who they should communicate with and when
- **Incremental commit rule**: Commit whenever there's a "complete, valuable change" — don't wait until everything is done

#### Step 3.4: Monitor the Swarm
- Agents self-assign from the task pool (lowest ID first, respecting blockedBy)
- Monitor progress via task list
- Redirect or help if someone gets stuck
- Synthesize results as they come in

#### Step 3.5: Integration & Verification
Once all tasks complete:
- Run integration verification (build, lint, type check, tests)
- Proceed to Phase 4

---

### Option B: Ralph Overnight (Joe goes to sleep)
Ralph runs in a shell loop. Each story gets a **FRESH context window** — no context exhaustion.

#### Step 3.0: Prerequisites
Run any manual setup flagged in Phase 2 (MCP installs, dependencies, env vars).

#### Step 3.1: Set Up Ralph
Convert the plan's work breakdown into `ralph/prd.json` with user stories and acceptance criteria:
```json
{
  "userStories": [
    {
      "id": "S1",
      "title": "Story title",
      "priority": 1,
      "passes": false,
      "acceptanceCriteria": ["Criterion 1", "Criterion 2"]
    }
  ]
}
```

Copy and customize for this project:
- `cp ~/.claude/templates/ralph-prompt.md ralph/prompt.md` — add project-specific test commands, tools, conventions
- `cp ~/.claude/templates/ralph.sh ralph/ralph.sh && chmod +x ralph/ralph.sh`

#### Step 3.2: Hand Off to Joe
Tell Joe:
```
Ralph is ready! To run overnight:

  ./ralph/ralph.sh              # Run all stories (max 20)
  ./ralph/ralph.sh 10           # Max 10 iterations
  ./ralph/ralph.sh 20 --review  # Run stories then auto-review at end

Each story runs in a FRESH context window (no context exhaustion).
Monitor anytime:
  tail -f ralph/ralph.log       # Watch live progress
  cat ralph/progress.txt        # See completed stories
  cat ralph/prd.json | python3 -c "import json,sys; d=json.load(sys.stdin); print(f'{sum(1 for s in d[\"userStories\"] if s[\"passes\"])}/{len(d[\"userStories\"])} done')"

In the morning: run /review → /ship → /compound
```

Phase 4-6 happen the next morning when Joe reviews the results.

---

## Phase 4: REVIEW (Multi-agent code review)

After execution completes, run `/review` to spawn 5-10 specialized review agents in parallel:
- Security, Performance, Error Handling, Code Quality, Simplicity
- Plus conditional reviewers based on what changed (database, UI, API, deployment)

Present findings categorized as P1 (must fix), P2 (should fix), P3 (consider).
Fix P1 issues before shipping. Ask Joe about P2s.

---

## Phase 5: SHIP

Run `/ship` to:
1. Final verification (build, lint, tests)
2. Commit with conventional format
3. Push and create PR

---

## Phase 6: COMPOUND (Knowledge capture)

After shipping, ask Joe: "Anything surprising or tricky during this build worth capturing for next time?"

If yes, run `/compound` to:
1. Capture the learning as a structured doc in `docs/solutions/`
2. Add one-liner to project CLAUDE.md
3. Future `/deepen-plan` runs will automatically find and reference it

Even if Joe says no, check: did any teammate encounter a workaround or unexpected behavior? If so, suggest capturing it.

---

## Scaling Guidelines

| Idea Size | Example | Teammates | Best For |
|-----------|---------|-----------|----------|
| **Small fix** | "Fix this button" | 1-2 | Swarm (present) |
| **Feature** | "Add auth system" | 2-3 | Swarm (present) or Ralph (overnight) |
| **New project** | "Build a CLI tool" | 3-5 | Swarm (present) or Ralph (overnight) |
| **Major refactor** | "Rewrite the API" | 3-4 | Ralph (overnight) — lots of sequential stories |
| **Large feature** | "Build entire dashboard" | 4-5 | Swarm (present) — needs coordination |

For small fixes (< 30 min of work), suggest skipping the full team and just doing Plan + Execute with subagents instead. Agent teams add overhead — only use them when parallel work actually helps.

---

## Quick Reference: The Full Pipeline

```
[Phase 0] Brainstorm (optional, if fuzzy)
    ↓
[Phase 1] Deep Plan (research + create plan) ← REQUIRES APPROVAL
    ↓
[Phase 1.5] Deepen Plan (optional, parallel research enhancement)
    ↓
[Phase 2] Design Agent Team (roles, tools/MCPs, communication) ← REQUIRES APPROVAL
    ↓
[Phase 3] Execute — pick one:
    ├─ [A] Swarm (Joe present — agents self-organize, you monitor)
    └─ [B] Ralph Overnight (fresh context per story, runs while you sleep)
    ↓
[Phase 4] Review (multi-agent code review via /review)
    ↓
[Phase 5] Ship (verify, commit, push, PR via /ship)
    ↓
[Phase 6] Compound (capture learnings via /compound)
```

---

## Anti-Patterns (AVOID)

- Spawning teammates that edit the same files (causes overwrites)
- Creating more than 5 teammates (coordination overhead kills productivity)
- Skipping the plan phase (the plan IS the product)
- Letting the lead implement instead of delegate (use delegate mode)
- Not setting up task dependencies (causes race conditions)
- Giving teammates vague prompts (they need full context since they don't inherit conversation history)
- Shipping without review (the review phase catches real bugs)
- Not compounding learnings (you lose institutional knowledge)
