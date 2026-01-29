# Workshop Execution Flow

**Goal:** Complete your assigned task, open a PR, get it reviewed and merged

This document maps the workshop phases to concrete actions.

---

## Overview

```
Setup → Individual Work → Collaboration & Review → Merge Point → Final Validation
```

**Time breakdown:**
- Setup: 10–15 min (see [01-setup.md](01-setup.md))
- Individual Work: 30–60 min
- Collaboration & Review: 20–40 min
- Merge Point: 10–20 min (facilitator-led)
- Final Validation: 10–15 min

---

## Phase 1: Setup

See [01-setup.md](01-setup.md) for detailed instructions.

**Checklist:**
- [ ] Environment ready
- [ ] Repository cloned
- [ ] On feature branch: `feat/<your-initials>-<task>`
- [ ] Dependencies installed
- [ ] Tests run
- [ ] Facilitator confirmed your setup

**Gate:** Do not start individual work until facilitator confirms your setup is complete.

---

## Phase 2: Individual Work

### 2.1 Understand Your Task

- [ ] Read your assigned GitHub issue (e.g., `#101`)
- [ ] Understand the acceptance criteria
- [ ] Ask facilitator if anything is unclear
- [ ] Check allowed edit lanes (see below)

### 2.2 Allowed Edit Lanes

During the workshop, you MAY ONLY edit:

**Primary Lane (application code):**
- `apps/web/src/features/workshop-outcome/`
  - `index.ts` – public API
  - `types.ts` – TypeScript types
  - `service.ts` – business logic
  - `ui/` – React components

**Test Lane:**
- `apps/web/__tests__/workshop-outcome.test.ts`

**Prototype Lane (spikes only):**
- `prototypes/<your-idea>.ts` (keep < 50 lines)

**Documentation Lane:**
- `docs/adr/ADR-NNN-<title>.md` (if architectural decision)
- `docs/workshop/<session>-notes.md` (if note-taking)

**Config (minimal, ask first):**
- `apps/web/package.json` (only if adding dependencies)
- `apps/web/tsconfig.json` (only if type config needed)

**NOT ALLOWED:**
- ❌ `.agents/**`
- ❌ `.cursor/**`
- ❌ `docs/STOP_CONDITIONS.md`
- ❌ `docs/adr/ADR-000-project-structure.md`
- ❌ Existing `supabase/migrations/**` (only add new migrations)
- ❌ Any new top-level directories
- ❌ Any files outside allowed lanes

### 2.3 Write Code

**Step-by-step:**

1. **Start with types**
   ```bash
   # Edit: apps/web/src/features/workshop-outcome/types.ts
   # Define your data structures first
   ```

2. **Implement service logic**
   ```bash
   # Edit: apps/web/src/features/workshop-outcome/service.ts
   # Replace TODO markers with real implementation
   ```

3. **Write tests as you go**
   ```bash
   # Edit: apps/web/__tests__/workshop-outcome.test.ts
   # Update test expectations to match your implementation
   ```

4. **Build UI (if needed)**
   ```bash
   # Edit: apps/web/src/features/workshop-outcome/ui/WorkshopOutcome.tsx
   # Create React components
   ```

5. **Export public API**
   ```bash
   # Edit: apps/web/src/features/workshop-outcome/index.ts
   # Export what other code can use
   ```

### 2.4 Test Frequently

Run tests after every meaningful change:

```bash
cd apps/web

# Run all tests
npm test

# Run tests in watch mode (auto-rerun on file change)
npm run test:watch

# Type-check
npx tsc --noEmit
```

**Expected:**
- [ ] Tests pass (or have expected, documented failures)
- [ ] No TypeScript errors in your files
- [ ] Code follows conventions (see `docs/STANDARDS.md`)

### 2.5 Commit Frequently

Use [Conventional Commits](https://www.conventionalcommits.org/):

```bash
# Example commits
git add apps/web/src/features/workshop-outcome/types.ts
git commit -m "feat: define WorkshopOutcomeData type"

git add apps/web/src/features/workshop-outcome/service.ts
git commit -m "feat: implement processWorkshopOutcome logic"

git add apps/web/__tests__/workshop-outcome.test.ts
git commit -m "test: add validation tests"
```

**Commit message format:**
- `feat:` – new feature or capability
- `fix:` – bug fix
- `test:` – adding or updating tests
- `refactor:` – code change that doesn't add features or fix bugs
- `docs:` – documentation only
- `chore:` – maintenance (deps, config)

### 2.6 Push Early, Push Often

```bash
# First push (creates remote branch)
git push -u origin feat/<your-initials>-<task>

# Subsequent pushes
git push
```

**Benefit:** Your work is backed up; facilitator can see progress; team can help if you're stuck.

### 2.7 Open a Draft PR Early

As soon as you have your first meaningful commit:

1. Go to GitHub: `https://github.com/<org>/origin8-phase-zero`
2. Click "Compare & pull request" (or "New pull request")
3. **Base branch:** `workshop/phase-zero`
4. **Compare branch:** `feat/<your-initials>-<task>`
5. **Mark as Draft** (important!)
6. Fill in PR template (auto-populated)
7. Create draft PR

**Why draft?**
- Signals you're not ready for review yet
- Team can see what you're working on
- CI checks start running
- You can push updates without pinging reviewers

---

## Phase 3: Collaboration & Review

### 3.1 Mark PR Ready for Review

When your work is complete:

- [ ] All tests pass locally: `npm test`
- [ ] No TypeScript errors: `npx tsc --noEmit`
- [ ] PR template checkboxes complete
- [ ] Code follows structure gates (`docs/STOP_CONDITIONS.md`)
- [ ] Commits follow conventional format
- [ ] You've self-reviewed your diff on GitHub

**Then:**
1. Go to your PR on GitHub
2. Click "Ready for review"
3. Request review from:
   - Another participant (peer review), AND
   - Facilitator (required)

### 3.2 During Review

**If reviewers request changes:**

1. Read feedback carefully
2. Ask questions if unclear (in PR comments)
3. Make changes in your local branch
4. Commit and push:
   ```bash
   git add <files>
   git commit -m "fix: address review feedback"
   git push
   ```
5. Reply to comments: "Done" or "Fixed in <commit>"
6. Re-request review when ready

**If reviewers approve:**
- [ ] At least one non-author approval
- [ ] Facilitator approval (required)
- [ ] All CI checks pass
- [ ] PR template fully checked
- [ ] No merge conflicts

**Then:** Notify facilitator that your PR is ready to merge.

### 3.3 Review Others' PRs (Optional but Encouraged)

Help your teammates:

1. Go to their PR
2. Review code changes:
   - Does it follow structure gates?
   - Are there obvious bugs?
   - Do tests cover the changes?
   - Is it clear what the code does?
3. Leave comments:
   - **Approve** if it looks good
   - **Request changes** if issues found
   - **Comment** if you have questions or suggestions

**Review standards:**
- Be constructive and specific
- Suggest improvements, don't just criticize
- Praise good patterns
- Ask questions if unclear

---

## Phase 4: Merge Point

**Facilitator-led process:**

### 4.1 Merge Order

Facilitator will merge PRs in this order:

1. **Documentation PRs** (ADRs, notes)
2. **Type/interface PRs** (no logic, just types)
3. **Service/logic PRs** (business logic)
4. **UI PRs** (React components)
5. **Integration PRs** (connect pieces together)

**Why this order?**
- Reduces merge conflicts
- Ensures dependencies are merged before dependents
- Makes rollback easier if needed

### 4.2 If Merge Conflicts Occur

**Facilitator will:**
1. Notify you that your branch has conflicts
2. Ask you to rebase onto latest `workshop/phase-zero`

**You do:**
```bash
# Fetch latest changes
git fetch origin

# Rebase your branch onto workshop/phase-zero
git checkout feat/<your-initials>-<task>
git rebase origin/workshop/phase-zero

# If conflicts occur, resolve them:
# 1. Edit conflicting files
# 2. git add <resolved-files>
# 3. git rebase --continue

# Force-push (rebase rewrites history)
git push --force-with-lease
```

**Then:** Notify facilitator that conflicts are resolved.

### 4.3 After Your PR is Merged

- [ ] Pull latest `workshop/phase-zero`:
  ```bash
  git checkout workshop/phase-zero
  git pull origin workshop/phase-zero
  ```
- [ ] Delete your local feature branch (optional):
  ```bash
  git branch -d feat/<your-initials>-<task>
  ```
- [ ] GitHub will offer to delete remote branch - accept it

---

## Phase 5: Final Validation

**Facilitator-led, whole team participates:**

### 5.1 Pull Latest Workshop Branch

```bash
git checkout workshop/phase-zero
git pull origin workshop/phase-zero
```

### 5.2 Reinstall Dependencies (if package.json changed)

```bash
cd apps/web
rm -rf node_modules package-lock.json
npm install
```

### 5.3 Run Full Test Suite

```bash
cd apps/web

# Run all tests
npm test

# Expected: All tests pass (or only documented expected failures)
```

### 5.4 Type Check

```bash
cd apps/web
npx tsc --noEmit

# Expected: No TypeScript errors
```

### 5.5 Manual Smoke Test (if applicable)

If a UI or API exists:

```bash
cd apps/web
npm run dev

# Open browser to http://localhost:5173
# Test key workflows manually
```

### 5.6 Review Completion Criteria

**Code criteria:**
- [ ] All TODOs in `workshop-outcome` feature completed
- [ ] Tests pass
- [ ] No linting errors
- [ ] No TypeScript errors
- [ ] Feature-first organization maintained

**Documentation criteria:**
- [ ] At least one ADR for key decision
- [ ] Workshop notes in `docs/workshop/` with attendees, decisions, action items
- [ ] README still accurate

**If all criteria met:**
- Facilitator opens final PR: `workshop/phase-zero → main`
- Team reviews and approves
- Merge to `main`
- **Workshop complete! 🎉**

---

## Common Issues During Execution

### Issue: "I don't know what to do next"

**Solution:**
1. Re-read your GitHub issue
2. Check TODO markers in `workshop-outcome` files
3. Run tests - failing tests tell you what to implement
4. Ask facilitator or teammate

### Issue: "Tests are failing and I don't know why"

**Solution:**
1. Read test error messages carefully
2. Use `console.log` to debug (in tests or code)
3. Run single test: `npm test -- workshop-outcome.test.ts`
4. Ask teammate to pair-debug
5. Ask facilitator if still stuck

### Issue: "I made changes outside allowed lanes by accident"

**Solution:**
1. Do NOT commit those changes
2. Revert them:
   ```bash
   git checkout -- <file-path>
   ```
3. Or move them to a separate branch for later discussion with facilitator

### Issue: "I'm blocked waiting for someone else's code"

**Solution:**
1. Create a temporary stub/mock of what you're waiting for
2. Continue with your implementation
3. Replace stub when the real code is merged
4. OR: Coordinate with teammate to define interface first, implement separately

### Issue: "My PR has been open for a while with no reviews"

**Solution:**
1. Check PR status - is it still marked as Draft?
2. Ping reviewer in PR comments: "@username ready for review"
3. Notify facilitator in Slack/chat
4. Offer to review someone else's PR (reciprocity helps)

---

## Quick Reference

**Phases:**
1. ✅ Setup (prereqs, clone, branch, install)
2. 🔨 Individual Work (code, test, commit, push, draft PR)
3. 👀 Collaboration & Review (ready for review, address feedback, approve)
4. 🔀 Merge Point (facilitator merges, resolve conflicts if needed)
5. ✔️ Final Validation (test suite, smoke test, merge to main)

**Edit Lanes:**
- ✅ `apps/web/src/features/workshop-outcome/`
- ✅ `apps/web/__tests__/workshop-outcome.test.ts`
- ✅ `prototypes/` (spikes < 50 lines)
- ✅ `docs/adr/`, `docs/workshop/`
- ❌ Everything else (unless facilitator approves)

**Commands:**
- Test: `cd apps/web && npm test`
- Type check: `cd apps/web && npx tsc --noEmit`
- Dev server: `cd apps/web && npm run dev`
- Reset: `./scripts/workshop-reset.sh` or `.ps1`

**Help:**
- Structure rules: `docs/STOP_CONDITIONS.md`
- Standards: `docs/STANDARDS.md`
- Setup issues: `docs/workshop/01-setup.md`
- Reset/recovery: `docs/workshop/03-retro-and-reset.md`
