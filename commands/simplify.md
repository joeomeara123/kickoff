# Simplify Code

Review and simplify code that was just written. Target: $ARGUMENTS (file path or "recent changes")

## Philosophy

Good code is simple code. After implementation, look for:

## Simplification Checklist

### 1. Remove Dead Code
- Unused imports
- Commented-out code
- Unreachable branches
- Unused variables

### 2. Reduce Complexity
- Nested conditionals that can be flattened
- Complex boolean expressions that can be simplified
- Functions doing too many things

### 3. Remove Over-Engineering
- Abstractions with only one use
- Configuration for things that won't change
- Defensive code for impossible scenarios
- Future-proofing that's not needed yet

### 4. Improve Clarity
- Rename unclear variables/functions
- Break up long functions (>30 lines)
- Add minimal comments only where logic isn't obvious

### 5. DRY (but not too DRY)
- Extract truly duplicated logic
- BUT: Don't abstract things that are only coincidentally similar
- 3 similar lines is often better than a premature abstraction

## Output

Show the diff of simplifications made, explaining each change.

## Guiding Principle

> "The best code is code you don't have to write."
> "The second best code is code that's obvious."
