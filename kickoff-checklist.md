# /kickoff Checklist

Cross-reference this during every `/kickoff` run. Check items off as they happen.
If Claude skips a step, call it out.

---

## Phase 0: BRAINSTORM (optional)
_Skip if your idea is clear and specific._

- [ ] Claude assessed whether brainstorming is needed
- [ ] If needed: asked ONE question at a time (not a wall of questions)
- [ ] Proposed 2-3 approaches with pros/cons
- [ ] Saved brainstorm to `docs/brainstorms/YYYY-MM-DD-topic.md`
- [ ] Direction confirmed before moving on

---

## Phase 1: DEEP PLAN
- [ ] Claude asked clarifying questions (What, Why, Where, Constraints)
- [ ] Used AskUserQuestion with structured options (not open-ended walls of text)
- [ ] Spawned Explore agent to research existing codebase
- [ ] Searched `docs/solutions/` for relevant past learnings
- [ ] Checked Context7 for relevant framework documentation
- [ ] Created plan with ALL required sections:
  - [ ] Objective
  - [ ] Architecture Overview
  - [ ] Work Breakdown (numbered units with files, dependencies, verification)
  - [ ] Tech Stack & Decisions (with WHY)
  - [ ] Risks & Mitigations
  - [ ] Verification Strategy
- [ ] Saved plan to `docs/plans/YYYY-MM-DD-<type>-<name>-plan.md`
- [ ] **Presented plan to me for approval**
- [ ] **I approved the plan** (nothing proceeds without this)

---

## Phase 1.5: DEEPEN PLAN (optional)
- [ ] Claude asked if I want to deepen the plan
- [ ] If yes:
  - [ ] Spawned codebase research agents (per section)
  - [ ] Fetched Context7 docs for mentioned technologies
  - [ ] Searched `docs/solutions/` for past learnings
  - [ ] Spawned review agents (security, performance, edge cases, over-engineering)
  - [ ] **All agents ran in PARALLEL** (not sequential)
  - [ ] Each plan section got "Research Insights" subsection
  - [ ] Plan file was updated with enhanced version

---

## Phase 2: DESIGN AGENT TEAM
- [ ] Claude identified roles based on work breakdown
- [ ] Each teammate has:
  - [ ] Clear name and role
  - [ ] Specific model assignment (Opus/Sonnet/Haiku)
  - [ ] Defined file ownership (NO overlapping files)
  - [ ] Dependencies listed
- [ ] **Tools & MCP assignment per agent:**
  - [ ] Each agent has specific tools/MCPs listed (not assumed)
  - [ ] Missing MCP servers flagged with install commands
  - [ ] Missing dependencies flagged with install commands
  - [ ] Prerequisites listed for manual setup before execution
- [ ] Communication pattern defined
- [ ] Task sequence defined (what runs in parallel, what depends on what)
- [ ] Verification method per teammate defined
- [ ] **Presented team design to me for approval**
- [ ] **I approved the team** (nothing proceeds without this)

---

## Phase 3: EXECUTE

### Step 3.0: Prerequisites
- [ ] Claude asked: "Are you staying to monitor, or Ralph overnight?"
- [ ] All manual prerequisites completed (MCP installs, dependencies, env vars)

### Option A: Swarm (I'm present)
- [ ] Team created via TeamCreate
- [ ] ALL tasks created via TaskCreate with dependencies (shared task pool)
- [ ] Each teammate spawned with:
  - [ ] Full plan context (not just a summary)
  - [ ] Their specific role and file ownership
  - [ ] **Their assigned tools/MCPs explicitly listed in the prompt**
  - [ ] Verification criteria
  - [ ] Communication instructions
  - [ ] Incremental commit rule
- [ ] Agents self-assigning from task pool (lowest ID first, respecting dependencies)
- [ ] Lead monitoring progress (not just waiting silently)
- [ ] Teammates committing incrementally (not one giant commit)
- [ ] Integration verification ran after all tasks complete:
  - [ ] Build passes
  - [ ] Lint passes
  - [ ] Type check passes
  - [ ] Tests pass

### Option B: Ralph Overnight (I'm going to sleep)
- [ ] Plan's work breakdown converted to `ralph/prd.json` with stories + acceptance criteria
- [ ] `ralph/prompt.md` created with project-specific commands, tools, conventions
- [ ] `ralph/ralph.sh` copied from template and made executable
- [ ] Claude gave me the run commands:
  - [ ] `./ralph/ralph.sh` (run all stories)
  - [ ] `tail -f ralph/ralph.log` (monitor)
  - [ ] `cat ralph/progress.txt` (check completed)
- [ ] **Each story runs in a FRESH context window** (not same session)
- [ ] Morning follow-up: run `/review` → `/ship` → `/compound`

---

## Phase 4: REVIEW
- [ ] `/review` ran (or equivalent multi-agent review)
- [ ] Core reviewers spawned IN PARALLEL:
  - [ ] Security
  - [ ] Performance
  - [ ] Error Handling
  - [ ] Code Quality
  - [ ] Simplicity
- [ ] Conditional reviewers spawned if applicable:
  - [ ] Data Migration (if DB changes)
  - [ ] Accessibility & UX (if UI changes)
  - [ ] API (if endpoints changed)
  - [ ] Deployment (if CI/config changed)
  - [ ] Test Coverage (if tests added/changed)
- [ ] Findings presented with severity levels (P1/P2/P3)
- [ ] P1 issues fixed before proceeding
- [ ] **Asked me about P2 issues**

---

## Phase 5: SHIP
- [ ] Final verification passed (build, lint, tests)
- [ ] Changes committed with conventional format
- [ ] Pushed to remote
- [ ] PR created with summary + test plan
- [ ] PR URL provided to me

---

## Phase 6: COMPOUND
- [ ] Claude asked: "Anything surprising or tricky worth capturing?"
- [ ] Claude checked if any teammate encountered workarounds
- [ ] If learning exists:
  - [ ] `/compound` ran (or equivalent)
  - [ ] Solution doc created in `docs/solutions/[category]/`
  - [ ] One-liner added to project CLAUDE.md
  - [ ] Global CLAUDE.md updated if pattern is universal
- [ ] Claude confirmed what was captured and where

---

## Red Flags (things that should NOT happen)
- ❌ Claude started coding before Phase 1 plan was approved
- ❌ Claude designed the team before I approved the plan
- ❌ Teammates were spawned with overlapping file ownership
- ❌ More than 5 teammates spawned
- ❌ Agents spawned WITHOUT explicit tool/MCP assignments in their prompts
- ❌ Missing MCP servers not flagged as prerequisites
- ❌ Review agents ran sequentially instead of in parallel
- ❌ Research agents in deepen-plan ran sequentially
- ❌ Claude shipped without running review
- ❌ No compound/learning capture was offered
- ❌ Claude skipped asking for my approval at plan and team phases
- ❌ Deepen-plan wrote code instead of just enhancing the plan
- ❌ Ralph running in the same context window instead of fresh contexts
- ❌ Used Standard mode instead of Swarm for agent execution
