# Specification for {Project Name}

Version: 1.0

---

## 1. Goal and Overview

{What problem does this solve? What does it replace? Who are the users?}

---

## 2. Architecture

### Backend

- Node.js + TypeScript
- Express
- SQLite database
- REST API (JSON)

### Frontend

- React + TypeScript
- Single Page Application (SPA)

### Deployment

- {How and where is this deployed?}

---

## 3. User Types and Role Model

### 3.1 Application roles

**SuperAdmin**
- Full access to all views and actions
- Can manage settings and users

**Admin**
- Full access except settings (read-only by default)

**User**
- Standard access to core features

**ReadOnly**
- Read-only access

---

## 4. Data Models

### 4.1 Settings

{Key configuration values – list all setting keys with descriptions.}

### 4.2 {Entity 1}

Fields:
- `id`
- {List all fields with types and constraints}

Derived logic:
- {Describe computed fields, validation rules, business logic}

### 4.3 {Entity 2}

Fields:
- `id`
- {List all fields}

---

## 5. API Endpoints

{Document key API routes, methods, request/response formats.}

---

## 6. UI Views

{List and describe the main views/pages with their functionality.}

---

## 7. Authentication

{Auth modes, token handling, session management, rate limiting.}

---

## 8. Logging & Audit

{What gets logged, retention policies, audit trail requirements.}

---

## 9. Open Work

See `BACKLOG.md` in the project root for all open tasks, features, and bugs.
