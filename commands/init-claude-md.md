# Initialize Project CLAUDE.md

Create a project-specific CLAUDE.md by analyzing the codebase.

## Analysis Steps

### 1. Detect Project Type
- Check for package.json, pyproject.toml, Cargo.toml, go.mod, etc.
- Identify framework (Next.js, React, FastAPI, etc.)

### 2. Discover Commands
```bash
# Check package.json scripts
cat package.json | jq '.scripts' 2>/dev/null

# Or pyproject.toml
cat pyproject.toml 2>/dev/null
```

### 3. Identify Key Files
- Entry points (index.ts, main.py, etc.)
- Configuration files
- Important utilities

### 4. Detect Conventions
- Code style (semicolons, quotes, etc.)
- Import style (ES modules, CommonJS)
- Naming conventions

### 5. Generate CLAUDE.md

Create `CLAUDE.md` in project root with:

```markdown
# [Project Name]

[Brief description based on README or package.json]

## Tech Stack
- [Framework]
- [Key dependencies]

## Common Commands
```bash
npm run dev      # Start development server
npm run build    # Build for production
npm run test     # Run tests
npm run lint     # Run linter
```

## Project Structure
- `src/` - Source code
- `tests/` - Test files
- ...

## Code Conventions
- [Style rules observed]
- [Import conventions]
- [Naming patterns]

## Important Files
- `src/index.ts` - Entry point
- ...

## Gotchas
- [Any unusual patterns or things to watch out for]
```

### 6. Commit

```bash
git add CLAUDE.md && git commit -m "docs: add CLAUDE.md for Claude Code context"
```

## Reminder

Tell user: "Update this file whenever you see Claude doing something incorrectly - add the correction to CLAUDE.md so it learns."
