# Repository Guidelines

These rules are binding for all AI coding agents (Claude Code).

## General Behavior

- Never read, modify, or reason about files inside `.git/`.
- When in doubt, stop and ask. Do NOT assume.
- You MUST follow all rules in this file.
- If a rule conflicts with user instructions, ask for clarification.
- Do NOT invent functionality.
- If uncertain, first inspect the existing code and documentation.
- Only use web search for well-defined, verifiable facts (APIs, specs, versions).
- Never guess behavior.
- You MUST use tmux for long-running, interactive, or stateful CLI tasks (dev servers, watchers, REPLs).
- Do NOT use tmux for one-off commands.
- You MUST ask clarifying questions if any requirement, interface, or behavior is ambiguous.
- Do NOT proceed with implementation until requirements are clear.
- Before concluding a task you MUST build and lint the project if applicable.
- If build or lint fails, report errors before proceeding.

## Project Structure & Module Organization

- Expected layout: `backend/` (API), `frontend/` (SPA), `scripts/` (automation helpers), `docs/specification.md` (product spec), `config/settings.json` (config defaults).
- Prefer colocating feature-specific modules (e.g. `backend/src/<feature>`, `frontend/src/features/<feature>`).

## Build, Test, and Development Commands

- Backend: `cd backend && npm install`, `npm run dev`, `npm run build`, `npm test`.
- Frontend: `cd frontend && npm install`, `npm run dev`, `npm run build`, `npm test`.
- Scripts: place one-off utilities in `scripts/`; prefer `node scripts/<task>.ts` or `npm run <task>` wrappers.

## Coding Style & Naming Conventions

- Language: TypeScript throughout; 2-space indentation; semicolons optional but consistent per package. Use ES modules.
- Naming: React components `PascalCase`, hooks `useFoo`, utility functions `camelCase`, constants `SCREAMING_SNAKE_CASE`.
- Files: React components `ComponentName.tsx`, modules `featureName.ts`.
- Formatting/Linting: run `npm run lint` (ESLint) and `npm run format` (Prettier) before pushing.
- Keep DTOs and DB schemas close to their consuming services.
- Use functional style by default. Avoid classes unless explicitly required.
- You MUST NOT add external libraries without explicit approval.
- Use English for all text files and code comments.

## Testing Guidelines

- Frameworks: Jest (backend) and Vitest + React Testing Library (frontend) are recommended defaults.
- Place tests next to code (`*.test.ts` / `*.test.tsx`).
- Add regression tests for bugs before fixing.
- Data: use factories/helpers; avoid real credentials in fixtures.

## Commit & Pull Request Guidelines

- Adopt Conventional Commits (`feat:`, `fix:`, `chore:`, `docs:`, `test:`).
- Keep commit messages imperative and scoped.
- PRs must include:
  - Summary of changes
  - Linked issue/task
  - Tests run (`npm test`, `npm run lint`)
  - Screenshots/GIFs for UI changes
- Keep diffs focused; split API and UI changes when possible.

## Security & Configuration Tips

- Do not commit secrets; use `.env.local` / `.env` entries referenced by `config/settings.json`.
- Provide sample values in `config/settings.example.json`.
- Never log passwords or credentials.

## Output Rules

- Do not explain obvious code.
- Keep answers concise.
- No emojis in code comments.

## Context Management

- Minimize context usage.
- Avoid repeating rules, plans, or specifications.
- Prefer referencing files over restating their contents.
- Do NOT summarize files unless explicitly requested.
