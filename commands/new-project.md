# New Project Setup

Initialize a new project with best practices. Project type: $ARGUMENTS

## Steps

1. **Identify project type** from arguments (nextjs, python, static, etc.)

2. **Create project structure** appropriate for the type:
   - Next.js: `npx create-next-app@latest` with TypeScript, Tailwind, App Router
   - Python: `uv init` or appropriate structure
   - Static: Basic HTML/CSS/JS structure

3. **Initialize Git** if not already:
   ```bash
   git init
   ```

4. **Create project CLAUDE.md** with:
   - Project description and purpose
   - Tech stack and dependencies
   - Common commands (dev, build, test, lint)
   - Code conventions for this project
   - Any gotchas or unusual patterns

5. **Set up testing**:
   - Next.js: Vitest or Jest
   - Python: pytest
   - Add initial test file structure

6. **Set up linting/formatting**:
   - ESLint + Prettier for JS/TS
   - Ruff for Python
   - Configure auto-format

7. **Create initial commit**:
   ```bash
   git add -A && git commit -m "Initial project setup with Claude Code best practices"
   ```

8. **Summary**: List what was created and next steps

## After Setup

Remind user:
- Update CLAUDE.md as conventions evolve
- Write tests before or alongside features
- Use `/verify` after significant changes
