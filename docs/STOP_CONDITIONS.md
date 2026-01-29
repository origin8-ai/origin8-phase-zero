# Stop Conditions: Project Structure Guardrails

**Purpose:** Prevent organizational debt and code drift by enforcing structure discipline.

## Gate Rules

### 1. Code Placement Gate

**Rule:** All application code MUST be placed in one of these directories:
- `apps/web/` - Frontend application code
- `packages/shared/` - Shared types and utilities
- `supabase/` - Database migrations, functions, config

**Stop Condition:** If a PR adds code files to root or creates new top-level directories without ADR, **BLOCK** the PR.

**Exception:** Configuration files (`.gitignore`, `package.json`, `tsconfig.json`, etc.) are allowed in root.

### 2. Directory Creation Gate

**Rule:** Any PR that adds a new top-level directory or significantly changes structure MUST include:
1. An ADR documenting the decision (in `docs/adr/`)
2. Clear rationale for why existing structure is insufficient
3. Update to this document if structure rules change

**Stop Condition:** If a PR adds directories without ADR, **BLOCK** the PR.

**Examples of structural changes requiring ADR:**
- Adding `apps/mobile/` (new app)
- Adding `packages/ui/` (new package)
- Moving code from `apps/web/` to root
- Creating `backend/` or `server/` directories

### 3. Feature Organization Gate

**Rule:** Code within `apps/web/src/` MUST follow feature-first organization:
- Features go in `src/features/<feature-name>/`
- Shared code (used by 3+ features) goes in `src/shared/`
- No layer-first organization (no `src/components/`, `src/services/`, `src/hooks/` at root level)

**Stop Condition:** If a PR creates layer-first directories in `apps/web/src/`, **BLOCK** the PR.

**Reference:** See `.agents/skills/solid/references/architecture.md` for feature-first principles.

### 4. Skills Structure Gate

**Rule:** Agent skills in `.agents/skills/` MUST use flat structure with prefix naming:
- ✅ `vercel-react-best-practices/`
- ✅ `supabase-postgres-best-practices/`
- ❌ `Vercel/vercel-react-best-practices/` (nested)
- ❌ `react-best-practices/` (no prefix, ambiguous)

**Stop Condition:** If a PR adds nested skill directories or skills without clear prefix, **BLOCK** the PR.

### 5. Documentation Gate

**Rule:** Significant architectural decisions MUST be documented:
- ADRs for structural changes (see above)
- Workshop notes in `docs/workshop/` for meeting decisions
- Migration plans in `docs/migration/` if rebuilding

**Stop Condition:** If a PR implements a decision made during workshop without documentation, **REQUEST** documentation before merge.

## Enforcement

### Pre-Merge Checklist

Before merging any PR, verify:
- [ ] No code files in root (except config)
- [ ] New directories have ADR (if structural change)
- [ ] Feature-first organization maintained (if frontend code)
- [ ] Skills use flat structure with prefix (if adding skills)
- [ ] Workshop decisions documented (if applicable)

### Manual Verification

Team members should manually verify structure compliance:
1. Review PR file tree for root-level code
2. Check for new directories and require ADR if structural
3. Verify feature-first organization in `apps/web/src/`
4. Confirm skills structure if skills are added/modified

### Automated Checks (Future)

Consider adding:
- GitHub Actions to check for root-level code files
- Pre-commit hooks to validate structure
- Linting rules for feature-first organization

## Escalation

If structure violations are discovered post-merge:
1. **Immediate:** Create issue to fix structure
2. **Within 24h:** Move code to correct location
3. **Document:** Update ADR if structure change was intentional but undocumented

## Rationale

These gates prevent:
- **Organizational debt** - Code scattered across root
- **Refactoring pain** - Reorganizing after code is written
- **Tool incompatibility** - Skills not loading in different tools
- **Feature confusion** - Layer-first organization hiding feature boundaries

**Cost of enforcement:** Low (quick PR review check)  
**Cost of violation:** High (refactoring, confusion, technical debt)

## Updates

This document should be updated when:
- New apps or packages are added (via ADR)
- Structure rules need refinement (via ADR)
- Team identifies new organizational risks

Last updated: 2026-01-29
