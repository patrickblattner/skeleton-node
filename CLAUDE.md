# {Project Name}

## What this project does

{One-paragraph description of what the application does and why it exists.}

## Key references

- `docs/specification.md` – full product spec, read this before implementing anything
- `docs/plan.md` – current implementation status and remaining scope
- `AGENTS.md` – coding rules, conventions, build commands
- `BACKLOG.md` – Kanban-style task tracking

## Project management – dual tracking rule

Tasks are tracked in two places kept in sync:

1. **`BACKLOG.md`** (source of truth for priorities and quick overview)
2. **GitHub Issues + Project Board** (for collaboration, linking PRs, filtering)

Workflow:
- New task? Add to `BACKLOG.md` first, then create a GitHub Issue.
- Completing a task? Update both `BACKLOG.md` (move to Done) and close the GitHub Issue.
- Use `gh issue list` / `gh issue create` for GitHub operations.

## Architecture

- **Backend:** Node.js + TypeScript + Express + SQLite (`backend/src/`)
- **Frontend:** React + TypeScript SPA (`frontend/src/`)
- **Config:** `config/settings.json` (non-secret), `config/settings.local.json` (secrets, not committed)
- **DB:** `data/app.sqlite`, schema in `backend/src/db/schema.sql`

## What is already implemented

{Update this section as features are completed. Group by Backend / Frontend / Config.}

### Backend

- {List implemented backend features}

### Frontend

- {List implemented frontend features}

### Config / Infra

- {List config and infrastructure items}

## What still needs to be done (priority order)

{Top 3-5 priorities. For the full list see `BACKLOG.md`.}

1. **{Feature/Task}** – {Brief description of what's needed}
2. **{Feature/Task}** – {Brief description}
3. **{Feature/Task}** – {Brief description}

## Dev commands

```bash
# Backend
cd backend && npm install
npm run dev       # API server (port 3000)
npm run build     # production build
npm test          # tests

# Frontend
cd frontend && npm install
npm run dev       # dev server (port 5173)
npm run build     # production bundle
npm test          # tests
```
