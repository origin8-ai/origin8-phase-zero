# Origin8 Phase Zero Workshop

**Status:** Workshop-Ready  
**Mode:** Execution Checklist

---

## 0. Read This First (Constraints)

### Hard Rules
- **Do NOT commit directly to `main`** – all work goes through PRs
- **Only edit in allowed lanes:**
  - `apps/web/src/features/workshop-outcome/` (primary exercise code)
  - `prototypes/` (disposable spikes < 50 lines)
  - `docs/adr/` (architectural decisions)
  - `docs/workshop/` (meeting notes)
- **Do NOT modify:**
  - `.agents/**` (AI skills)
  - `.cursor/**` (workshop rules)
  - `docs/STOP_CONDITIONS.md` (structure contract)
  - `docs/adr/ADR-000-project-structure.md` (structure baseline)
  - Existing files in `supabase/migrations/` (only add new migrations)

### Quick Links
- [Structure Guardrails](docs/STOP_CONDITIONS.md)
- [Workshop Context & Phases](docs/workshop/context.md)
- [Facilitator Dry-Run Checklist](docs/workshop/facilitator-dry-run-checklist.md)
- [Stack Reference](docs/STACK_REFERENCE.md)
- [Standards (commits, ADRs, code)](docs/STANDARDS.md)

---

## 1. Setup (10–15 min)

### 1.1 Prerequisites Installed
- [ ] Git installed and configured
- [ ] Node.js 18+ installed
- [ ] npm (or pnpm/yarn) installed
- [ ] Cursor IDE installed
- [ ] GitHub account with repo access

### 1.2 Clone, Branch, and Configure Git
```bash
# Clone the repository
git clone <repo-url>
cd origin8-phase-zero

# Verify you're on the workshop branch
git checkout workshop/phase-zero

# Create your feature branch
git checkout -b feat/<your-initials>-<task-name>

# Configure Git identity (if not already set)
git config user.name "Your Name"
git config user.email "your.email@example.com"
```

### 1.3 Run Preflight Checks
```bash
# Run the preflight check script
# On Unix/Mac:
./scripts/preflight-check.sh

# On Windows:
.\scripts\preflight-check.ps1
```

**Expected output:**
- [ ] Dependencies installed successfully
- [ ] Tests run and pass (or show expected baseline failures)
- [ ] Git status clean
- [ ] Can create and switch branches

**Troubleshooting:** See [docs/workshop/01-setup.md](docs/workshop/01-setup.md) for detailed steps.

---

## 2. Workshop Branching Model

### 2.1 Branches You Must Use
- **`workshop/<date>`** – base branch for all workshop work (e.g., `workshop/phase-zero`)
- **`feat/<initials>-<task>`** – your feature branch, created from `workshop/<date>`
- **`docs/<initials>-<topic>`** – (optional) for ADR-heavy documentation work

### 2.2 Branches You Must Not Touch
- **`main`** – protected; only facilitator merges the final workshop PR here

### 2.3 Branch Creation
```bash
# Always branch from workshop/<date>
git checkout workshop/phase-zero
git pull origin workshop/phase-zero
git checkout -b feat/<your-initials>-<task>
```

---

## 3. Where You Are Allowed to Edit

### 3.1 Application Code Lane (workshop-outcome feature)
**Primary lane for the exercise:**
- `apps/web/src/features/workshop-outcome/`
  - `index.ts` – public exports
  - `types.ts` – TypeScript interfaces/types
  - `service.ts` – business logic
  - `ui/` – React components

**Test lane:**
- `apps/web/__tests__/workshop-outcome.test.ts` – write tests here

**Rules:**
- ✅ Add new files within this feature
- ✅ Modify existing files within this feature
- ❌ Do NOT create new top-level features without facilitator approval
- ❌ Do NOT add code outside this feature (except in shared/ if truly shared by 3+ features)

### 3.2 Prototype Lane (prototypes/)
**For rapid spikes and proof-of-concepts:**
- `prototypes/<your-idea>.ts` (or `.tsx`, `.md`)

**Rules:**
- ✅ Keep files < 50 lines
- ✅ Delete after workshop or when no longer needed
- ❌ Do NOT put production code here

### 3.3 Documentation Lane (ADRs and workshop notes)
**For decisions and notes:**
- `docs/adr/ADR-NNN-<title>.md` – architectural decisions
- `docs/workshop/<session>-notes.md` – meeting notes

**Rules:**
- ✅ Use the ADR template from `.cursor/rules/decision-templates.md`
- ✅ Number ADRs sequentially (001, 002, ...)
- ❌ Do NOT edit ADR-000 (structure baseline)

---

## 4. Execution Flow

Follow this flow during the workshop. Details in [docs/workshop/02-execution-flow.md](docs/workshop/02-execution-flow.md).

### 4.1 Setup
- [ ] Complete section 1 (Setup) above
- [ ] Confirm with facilitator that your environment is ready

### 4.2 Individual Work
- [ ] Create your feature branch: `feat/<initials>-<task>`
- [ ] Implement changes in `apps/web/src/features/workshop-outcome/`
- [ ] Write or update tests in `apps/web/__tests__/`
- [ ] Commit frequently with conventional commit messages
- [ ] Push to GitHub: `git push -u origin feat/<initials>-<task>`
- [ ] Open a **Draft PR** to `workshop/<date>` early

### 4.3 Collaboration & Review
- [ ] Mark your PR as "Ready for Review" when tests pass
- [ ] Request review from another participant or facilitator
- [ ] Address review feedback
- [ ] Get at least one approval

### 4.4 Merge Point
- [ ] Ensure all PR template checkboxes are complete
- [ ] Confirm tests pass in CI
- [ ] Facilitator merges your PR to `workshop/<date>`

### 4.5 Final Validation
- [ ] All features merged to `workshop/<date>`
- [ ] Run full test suite: `npm test`
- [ ] Facilitator opens final PR: `workshop/<date>` → `main`
- [ ] Team reviews and approves final PR

---

## 5. Git & PR Rules

### 5.1 Branch Naming
- Feature: `feat/<initials>-<short-task>` (e.g., `feat/rm-form-validation`)
- Docs: `docs/<initials>-<topic>` (e.g., `docs/rm-adr-auth`)

### 5.2 Commit Rules
Use [Conventional Commits](https://www.conventionalcommits.org/):
- `feat: add user form validation`
- `fix: correct null check in service`
- `docs: add ADR for authentication`
- `test: add unit tests for validation`
- `chore: update dependencies`

### 5.3 PR Rules
- [ ] Use the PR template (auto-populated)
- [ ] Link to an issue or ADR: `#<number>`
- [ ] Keep PRs small: < 30 files, < 400 lines changed
- [ ] Open as Draft early, mark Ready when tests pass
- [ ] Get at least one approval before merge
- [ ] Only touch allowed workshop lanes (see section 3)
- [ ] Reference [docs/STOP_CONDITIONS.md](docs/STOP_CONDITIONS.md) for structure gates

---

## 6. Completion Criteria

### 6.1 Code Criteria
- [ ] All TODOs in `apps/web/src/features/workshop-outcome/` completed
- [ ] Tests in `apps/web/__tests__/workshop-outcome.test.ts` pass
- [ ] No linting errors
- [ ] No TypeScript errors (strict mode)
- [ ] Code follows feature-first organization

### 6.2 Documentation Criteria
- [ ] At least one ADR documenting a key decision
- [ ] Workshop notes in `docs/workshop/` with:
  - Attendees
  - Decisions made
  - Action items for next steps
- [ ] README still accurate (or updated if flow changed)

---

## 7. Reset & Recovery

### 7.1 When Something Is Broken

**If your local branch is broken:**
```bash
# Discard all local changes and reset to remote
git fetch origin
git reset --hard origin/workshop/phase-zero
git clean -fd

# Create a new feature branch
git checkout -b feat/<initials>-<new-task>
```

**If you accidentally committed to `main`:**
```bash
# Create a feature branch from current position
git checkout -b feat/<initials>-recovery

# Reset main to remote
git checkout main
git reset --hard origin/main

# Continue work on feature branch
git checkout feat/<initials>-recovery
```

**If tests are failing mysteriously:**
```bash
# Clean install dependencies
rm -rf node_modules package-lock.json
npm install

# Run preflight check again
./scripts/preflight-check.sh  # or .ps1 on Windows
```

### 7.2 Canonical Reset Commands

**Full reset script:**
```bash
# On Unix/Mac:
./scripts/workshop-reset.sh

# On Windows:
.\scripts\workshop-reset.ps1
```

**What it does:**
- Fetches latest from `origin/workshop/<date>`
- Resets your working directory to clean state
- Reinstalls dependencies
- Runs tests to confirm baseline

**When to use:**
- You're completely stuck
- Your branch has irrecoverable merge conflicts
- Facilitator calls for a group reset

**Troubleshooting:** See [docs/workshop/03-retro-and-reset.md](docs/workshop/03-retro-and-reset.md)

---

## 8. Reference Links

### 8.1 Architecture & Structure
- [Project Structure ADR](docs/adr/ADR-000-project-structure.md)
- [Structure Guardrails](docs/STOP_CONDITIONS.md)
- [Project Assessment](docs/PROJECT_STRUCTURE_ASSESSMENT.md)

### 8.2 Stack Reference
- [Stack Reference (detailed)](docs/STACK_REFERENCE.md)
- Vercel React Best Practices: `.agents/skills/vercel-react-best-practices/`
- SOLID Principles: `.agents/skills/solid/`
- Supabase Best Practices: `.agents/skills/supabase-postgres-best-practices/`

### 8.3 Standards
- [Development Standards](docs/STANDARDS.md)
- [Workshop Facilitator Rules](.cursor/rules/workshop-facilitator.md)
- [Decision Templates](.cursor/rules/decision-templates.md)

### 8.4 Workshop Execution
- [Workshop Context & Phases](docs/workshop/context.md)
- [Setup Guide](docs/workshop/01-setup.md)
- [Execution Flow](docs/workshop/02-execution-flow.md)
- [Retro & Reset](docs/workshop/03-retro-and-reset.md)
- [Facilitation Operator Timeline](docs/workshop/facilitation-operator-timeline.md) (facilitator only)
