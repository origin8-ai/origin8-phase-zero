# Development Standards

## Code Standards

### TypeScript
- **Strict mode required** for all new code
- No `any` types without explicit justification
- Prefer interfaces for public APIs, types for internal

### React
- Follow SOLID principles (see `.agents/skills/solid/`)
- Feature-first organization (see `docs/adr/ADR-000-project-structure.md`)
- Prefer composition over prop proliferation
- Use TanStack Query for server state
- Keep components under 200 lines

### Testing
- Unit tests for business logic
- Integration tests for features
- E2E tests for critical user flows
- Minimum 70% coverage for new features

## Documentation Standards

### Architectural Decision Records (ADRs)
- **Location:** `docs/adr/`
- **Template:** Use `.cursor/rules/decision-templates.md`
- **Format:**
  - Status (Proposed/Accepted/Deprecated/Superseded)
  - Context (what forces are at play)
  - Decision (what we decided)
  - Consequences (what becomes easier/harder)
- **Naming:** `ADR-NNN-short-title.md` (zero-padded 3 digits)

### Workshop Notes
- **Location:** `docs/workshop/`
- **Contents:**
  - Date and attendees
  - Decisions made
  - Action items
  - Blockers identified

### Migration Plans
- **Location:** `docs/migration/`
- **Required if:** Rebuilding from existing codebase
- **Must include:**
  - Current state assessment
  - Target state definition
  - Step-by-step migration path
  - Rollback strategy

## Database Standards

### Migrations
- **Never edit existing migration files** in `supabase/migrations/`
- **Always add new migrations** with timestamps
- **Include rollback SQL** in migration comments or separate file
- **Test migrations** on local Supabase instance before committing

### Schema Changes
- Document breaking changes in ADR
- Coordinate with team before deploying
- Plan for zero-downtime if production exists

## Git Standards

### Commit Messages
Follow [Conventional Commits](https://www.conventionalcommits.org/):
- `feat: add user authentication`
- `fix: correct null pointer in dashboard`
- `docs: update API documentation`
- `chore: update dependencies`
- `refactor: extract validation logic`

### Branching
- `main`: protected, production-ready code
- `workshop/<date>`: workshop integration branch
- `feat/<initials>-<task>`: feature branches
- `docs/<initials>-<topic>`: documentation branches

### Pull Requests
- Use PR template (`.github/PULL_REQUEST_TEMPLATE.md`)
- Link to issue or ADR
- Get at least one approval before merging
- Keep PRs small (< 30 files, < 400 lines changed)
- Squash-merge feature branches

## Code Review Standards

### Reviewers Must Check
- [ ] Code follows structure gates (`docs/STOP_CONDITIONS.md`)
- [ ] Tests pass and cover new code
- [ ] No hard-coded secrets or credentials
- [ ] TypeScript strict mode satisfied
- [ ] Changes are in allowed workshop lanes (if workshop PR)

### Authors Must Provide
- Clear PR description (one sentence)
- Link to relevant issue/ADR
- Notes on any tricky/non-obvious code
- Confirmation that tests pass locally

## Quality Gates

### Pre-Commit
- Linting passes (ESLint, Prettier)
- Types check (TypeScript)
- Unit tests pass

### Pre-Merge
- All checks pass (CI)
- At least one approval
- No merge conflicts
- PR template checklist complete

### Pre-Deploy
- Integration tests pass
- E2E tests pass
- Database migrations tested
- Rollback plan documented
