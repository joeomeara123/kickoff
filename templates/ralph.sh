#!/bin/bash
# Ralph - Autonomous Story Executor
# Runs Claude Code in a FRESH context window per story.
# This is critical: fresh context prevents context exhaustion across stories.
#
# Usage:
#   ./ralph.sh              # Run until all stories done (max 20 iterations)
#   ./ralph.sh 5            # Run max 5 iterations
#   ./ralph.sh 10 --review  # Run 10 iterations, then run /review at the end
#
# Setup:
#   1. Create ralph/ directory in your project
#   2. Copy this script + prompt.md + prd.json into ralph/
#   3. chmod +x ralph.sh
#   4. Run from project root: ./ralph/ralph.sh

set -euo pipefail

MAX_ITERATIONS=${1:-20}
RUN_REVIEW=${2:-""}
RALPH_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$RALPH_DIR")"
PRD_FILE="$RALPH_DIR/prd.json"
PROGRESS_FILE="$RALPH_DIR/progress.txt"
PROMPT_FILE="$RALPH_DIR/prompt.md"
LOG_FILE="$RALPH_DIR/ralph.log"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}  Ralph - Autonomous Story Executor${NC}"
echo -e "${BLUE}  Project: ${PROJECT_DIR}${NC}"
echo -e "${BLUE}  Max iterations: ${MAX_ITERATIONS}${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# Validate setup
if [ ! -f "$PRD_FILE" ]; then
    echo -e "${RED}ERROR: prd.json not found at $PRD_FILE${NC}"
    exit 1
fi

if [ ! -f "$PROMPT_FILE" ]; then
    echo -e "${RED}ERROR: prompt.md not found at $PROMPT_FILE${NC}"
    exit 1
fi

# Initialize progress file if missing
if [ ! -f "$PROGRESS_FILE" ]; then
    echo "# Ralph Progress Log" > "$PROGRESS_FILE"
    echo "# Started: $(date)" >> "$PROGRESS_FILE"
    echo "" >> "$PROGRESS_FILE"
fi

# Count remaining stories
count_remaining() {
    python3 -c "
import json
with open('$PRD_FILE') as f:
    prd = json.load(f)
stories = prd.get('userStories', prd.get('stories', []))
remaining = sum(1 for s in stories if not s.get('passes', False))
print(remaining)
" 2>/dev/null || echo "?"
}

# Main loop - each iteration is a FRESH Claude Code context
for i in $(seq 1 "$MAX_ITERATIONS"); do
    REMAINING=$(count_remaining)

    # Check if all stories are done
    if [ "$REMAINING" = "0" ]; then
        echo ""
        echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        echo -e "${GREEN}  ALL STORIES COMPLETE!${NC}"
        echo -e "${GREEN}  Finished in $((i - 1)) iterations${NC}"
        echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        break
    fi

    echo ""
    echo -e "${YELLOW}═══ Iteration $i/$MAX_ITERATIONS ═══ $REMAINING stories remaining ═══${NC}"
    echo "$(date): Starting iteration $i ($REMAINING remaining)" >> "$LOG_FILE"

    # Build the prompt: Ralph instructions + current PRD state
    RALPH_PROMPT="$(cat "$PROMPT_FILE")

## Current PRD
$(cat "$PRD_FILE")

## Current Progress
$(tail -20 "$PROGRESS_FILE")

## Instructions for this iteration
1. Read the PRD above
2. Find the next story with passes: false (lowest priority value)
3. Implement it fully
4. Self-verify (run tests, type checks, etc.)
5. If all acceptance criteria pass: commit, then update prd.json to set passes: true for that story
6. Append to progress.txt with: date, story ID, what changed, verification evidence
7. Exit when done with this ONE story (do NOT start the next one)

IMPORTANT: Only do ONE story per iteration. Exit after completing or failing one story."

    # Run Claude Code in headless mode (-p flag = print/non-interactive)
    # Each invocation is a FRESH context window
    cd "$PROJECT_DIR"
    if claude -p "$RALPH_PROMPT" --dangerouslySkipPermissions 2>&1 | tee -a "$LOG_FILE"; then
        echo -e "${GREEN}  Iteration $i completed successfully${NC}"
        echo "$(date): Iteration $i completed" >> "$LOG_FILE"
    else
        echo -e "${RED}  Iteration $i failed (exit code: $?)${NC}"
        echo "$(date): Iteration $i FAILED" >> "$LOG_FILE"
        # Don't exit on failure — try next story
    fi

    # Brief pause between iterations
    sleep 2
done

# Final summary
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}  Ralph Summary${NC}"
FINAL_REMAINING=$(count_remaining)
echo -e "${BLUE}  Stories remaining: $FINAL_REMAINING${NC}"
echo -e "${BLUE}  Log: $LOG_FILE${NC}"
echo -e "${BLUE}  Progress: $PROGRESS_FILE${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# Optional: run review at the end
if [ "$RUN_REVIEW" = "--review" ] && [ "$FINAL_REMAINING" = "0" ]; then
    echo ""
    echo -e "${YELLOW}Running /review on completed work...${NC}"
    claude -p "Run /review on all changes since the branch was created. Summarize findings." --dangerouslySkipPermissions 2>&1 | tee -a "$LOG_FILE"
fi
