# skeleton-node

Project scaffold for Node.js + TypeScript applications developed with Claude Code.

Clone this repo to bootstrap a new project with all the structure, conventions, and AI agent instructions already in place.

## What's included

| File | Purpose |
|------|---------|
| `CLAUDE.md` | Project context for Claude Code (architecture, status, priorities) |
| `AGENTS.md` | Coding rules and conventions for AI agents |
| `BACKLOG.md` | Kanban board for task tracking |
| `PROJECT-README.md` | Template README for your project (rename to `README.md`) |
| `.gitignore` | Standard ignores for Node.js projects |
| `setup-github.sh` | Script to create GitHub labels for issue tracking |
| `docs/specification.md` | Product specification template |
| `docs/plan.md` | Implementation plan template |
| `docs/user-guide.md` | End-user documentation template |

## Usage

```bash
# 1. Clone the skeleton
gh repo clone patrickblattner/skeleton-node my-project
cd my-project

# 2. Reset git history
rm -rf .git
git init

# 3. Replace the skeleton README with the project template
mv PROJECT-README.md README.md

# 4. Search and replace all {placeholders}:
#    {Project Name}  – display name (e.g. "My App")
#    {owner}/{repo}  – GitHub repo path (e.g. "patrickblattner/my-app")
#    {repo}          – directory name (e.g. "my-app")

# 5. Fill in docs/specification.md first – it drives everything else

# 6. Optional: set up GitHub labels
bash setup-github.sh owner/repo

# 7. Start coding with Claude Code
claude
```

## Recommended workflow

1. Write the spec in `docs/specification.md`
2. Break work into `BACKLOG.md` items
3. Keep `docs/plan.md` updated as you implement
4. Keep `CLAUDE.md` "What is already implemented" current
5. Track dual: `BACKLOG.md` + GitHub Issues

## Conventions baked in

- **TypeScript** throughout, 2-space indent, ES modules
- **Backend:** `backend/src/` with feature colocation
- **Frontend:** `frontend/src/features/` with feature colocation
- **Tests:** next to code (`*.test.ts(x)`), Jest (backend) / Vitest (frontend)
- **Commits:** Conventional Commits (`feat:`, `fix:`, `chore:`, etc.)
- **No new deps** without explicit approval
