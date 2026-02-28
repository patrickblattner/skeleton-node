# {Project Name}

{One-paragraph description of what the application does.}

---

## Prerequisites

- Node.js (current LTS)

## Setup

```bash
git clone https://github.com/{owner}/{repo}.git
cd {repo}
```

### Backend

```bash
cd backend
npm install
npm run dev       # starts the API server on port 3000
```

### Frontend

```bash
cd frontend
npm install
npm run dev       # starts dev server on port 5173
```

### Run tests

```bash
cd backend && npm test
cd frontend && npm test
```

### Build

```bash
cd backend && npm run build
cd frontend && npm run build
```

---

## Project Structure

```
{repo}/
├── backend/          Backend API
│   └── src/
├── frontend/         Frontend SPA
│   └── src/
├── config/           Configuration files
├── data/             Database (gitignored)
├── docs/             Documentation
│   ├── specification.md
│   ├── plan.md
│   └── user-guide.md
├── scripts/          Utility scripts
├── AGENTS.md         AI agent coding rules
├── BACKLOG.md        Kanban task tracking
├── CLAUDE.md         AI project context
└── README.md
```

---

## Configuration

Copy the example config and adjust:

```bash
cp config/settings.example.json config/settings.json
```

---

## For developers

See `AGENTS.md` for coding conventions and `docs/plan.md` for implementation status.
