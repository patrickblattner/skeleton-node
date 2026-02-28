# Implementation Plan (current state)

Guides how we execute against `docs/specification.md` without duplicating work already finished.

---

## 1) Current status

{Update this section as features are completed. One dense paragraph per area.}

- Backend: {Describe implemented backend features}
- Frontend: {Describe implemented frontend features}
- Config: {Describe config/infra setup}
- Tests/Lint/Build: {Status of CI, tests, linting}

---

## 2) Conventions to keep

- TypeScript everywhere; 2-space indent; ES modules.
- Feature colocation: backend `src/<feature>` and frontend `src/features/<feature>`.
- Tests next to code (`*.test.ts(x)`), prefer Vitest/Jest.
- No new deps without approval; prefer stdlib/hand-rolled utilities.

---

## 3) Project Structure

### Pages / Features

- {List main frontend views/pages}

### Shared

- API client
- DTOs
- {Other shared modules}

---

## 4) Database Schema (Logical)

- {List tables with key columns}

---

## 5) Non-Goals (v1)

- {List things explicitly out of scope}

---

## 6) Definition of Done

- Backend builds and tests pass
- Frontend builds and tests pass
- App starts locally without errors
- {Project-specific acceptance criteria}
