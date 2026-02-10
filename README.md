# Kickoff

A structured Claude Code workflow for taking any idea from plan to shipped code with agent teams, parallel research, multi-agent review, and compounding knowledge capture.

Inspired by [Compound Engineering](https://every.to/chain-of-thought/compound-engineering-how-every-codes-with-agents) from Every.to, enhanced with the [Compound Engineering Plugin](https://github.com/EveryInc/compound-engineering-plugin).

## The Pipeline

```
[Phase 0] Brainstorm (optional, if idea is fuzzy)
    |
[Phase 1] Deep Plan (research + create plan)            <- REQUIRES APPROVAL
    |
[Phase 1.5] Deepen Plan (optional, 10-20 parallel research agents)
    |
[Phase 2] Design Agent Team (roles, tools/MCPs, comms)  <- REQUIRES APPROVAL
    |
[Phase 3] Execute - pick one:
    |-- [A] Swarm (you're present - agents self-organize)
    |-- [B] Ralph Overnight (fresh context per story, runs while you sleep)
    |
[Phase 4] Review (5-10 specialized review agents in parallel)
    |
[Phase 5] Ship (verify, commit, push, PR)
    |
[Phase 6] Compound (capture learnings for future plans)
```

## Installation

Copy into your Claude Code config:

```bash
# Skills
cp -r skills/kickoff ~/.claude/skills/

# Commands
cp commands/*.md ~/.claude/commands/

# Templates (for Ralph overnight automation)
mkdir -p ~/.claude/templates
cp templates/* ~/.claude/templates/

# Checklist (for cross-referencing during runs)
cp kickoff-checklist.md ~/.claude/
```

## Usage

### Full Pipeline
```
/kickoff I want to build a poker hand history tracker
```

### Individual Commands
| Command | Purpose |
|---------|---------|
| `/kickoff` | Full pipeline: plan, team, execute, review, ship, compound |
| `/plan` | Quick implementation plan (no team) |
| `/deepen-plan` | Enhance a plan with 10-20 parallel research agents |
| `/review` | Multi-agent code review (5-10 specialized agents) |
| `/compound` | Capture a solved problem as structured docs |
| `/verify` | Build + lint + type check + tests |
| `/ship` | Verify + commit + push + create PR |
| `/simplify` | Code cleanup pass |

### Overnight Automation (Ralph)
After planning (Phases 0-2), hand off to Ralph for autonomous overnight execution:

```bash
./ralph/ralph.sh              # Run all stories (max 20)
./ralph/ralph.sh 10           # Max 10 iterations
./ralph/ralph.sh 20 --review  # Run stories then auto-review

# Monitor
tail -f ralph/ralph.log       # Watch live
cat ralph/progress.txt        # See completed stories
```

Each story runs in a **fresh context window** - no context exhaustion across stories.

## Key Concepts

### 80/20 Rule
80% of time on planning + review, 20% on execution. 4 of 7 phases are research/review. Only Phase 3 writes production code.

### Swarm Execution
Always use swarm mode for agent teams. Agents self-organize from a shared task pool, grabbing tasks as dependencies resolve.

### Tool/MCP Assignment
Every agent gets explicit tool assignments in Phase 2. Missing MCP servers are flagged as prerequisites with install commands before execution begins.

### Compounding Knowledge
`/compound` writes structured solution docs to `docs/solutions/` with YAML frontmatter. `/deepen-plan` automatically searches these in future planning sessions. Every bug makes every future plan smarter.

### Knowledge Base Structure
```
your-project/
  docs/
    brainstorms/     <- Phase 0 outputs
    plans/           <- Phase 1 outputs
    solutions/       <- Phase 6 outputs (searched by /deepen-plan)
      build-errors/
      runtime-errors/
      platform-quirks/
      ...
  progress.txt       <- Append-only execution log
  CLAUDE.md          <- Project conventions + one-liner learnings
```

## Checklist

Use `kickoff-checklist.md` as a cross-reference during every `/kickoff` run. It covers every phase with specific items to verify, plus a "Red Flags" section for things that should never happen.

## Credits

- [Compound Engineering](https://every.to/chain-of-thought/compound-engineering-how-every-codes-with-agents) by Dan Shipper / Every.to
- [Compound Engineering Plugin](https://github.com/EveryInc/compound-engineering-plugin) by Every, Inc.
- [Boris Cherny's workflow philosophy](https://x.com/boris_cherny) for plan-first development
