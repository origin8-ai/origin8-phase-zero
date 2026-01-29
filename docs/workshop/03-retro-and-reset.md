# Workshop Retro and Reset Guide

**Purpose:** Safely recover from broken states and prepare for post-workshop work

---

## Part 1: Recovery Procedures

Use these when something goes wrong during the workshop.

### Scenario A: Local Branch is Broken

**Symptoms:**
- Too many merge conflicts
- Accidentally committed to wrong branch
- Working directory is a mess
- Tests fail but you don't know why

**Solution: Hard Reset to Clean State**

```bash
# Save any work you want to keep (optional)
git stash

# Fetch latest from remote
git fetch origin

# Hard reset to workshop base branch
git reset --hard origin/workshop/phase-zero

# Clean untracked files and directories
git clean -fd

# Create fresh feature branch
git checkout -b feat/<your-initials>-<new-task>

# If you saved work, restore it (be careful of conflicts)
git stash pop
```

**When to use:** Your branch is unsalvageable and you need to start over.

---

### Scenario B: Accidentally Committed to `main` or Wrong Branch

**Symptoms:**
- `git branch` shows you're on `main` or another protected branch
- You have commits that shouldn't be there

**Solution: Move Commits to Correct Branch**

```bash
# If you're on main with new commits:
git checkout main

# Create feature branch from current position (preserves commits)
git checkout -b feat/<your-initials>-recovery

# Reset main to match remote
git checkout main
git reset --hard origin/main

# Continue work on feature branch
git checkout feat/<your-initials>-recovery
```

**When to use:** You committed to the wrong branch but the commits themselves are good.

---

### Scenario C: Merge Conflicts During Rebase

**Symptoms:**
- Ran `git rebase` and now you're stuck in conflict resolution
- Don't know how to resolve conflicts

**Solution: Abort and Ask for Help**

```bash
# Abort the rebase
git rebase --abort

# You're back to pre-rebase state
# Ask facilitator or teammate for help with rebase

# When ready to try again:
git fetch origin
git rebase origin/workshop/phase-zero
```

**When to use:** You're stuck in a rebase and not sure how to proceed.

---

### Scenario D: Tests Failing Mysteriously

**Symptoms:**
- Tests passed before, now they fail
- No obvious code changes
- Error messages are cryptic

**Solution: Clean Reinstall**

```bash
cd apps/web

# Delete node_modules and lock file
rm -rf node_modules package-lock.json  # Unix/Mac
# OR
Remove-Item -Recurse -Force node_modules, package-lock.json  # PowerShell

# Reinstall from scratch
npm install

# Try tests again
npm test
```

**When to use:** Dependency-related issues or stale build artifacts.

---

### Scenario E: Pushed Wrong Code to Remote

**Symptoms:**
- Accidentally pushed commits you didn't mean to
- Pushed to wrong branch
- Need to undo a push

**Solution: Force Push (Only Safe for Feature Branches)**

```bash
# ONLY DO THIS ON YOUR FEATURE BRANCH, NEVER ON MAIN OR WORKSHOP/*

# Reset to earlier commit (find commit hash with git log)
git reset --hard <commit-hash>

# Force push (overwrites remote)
git push --force-with-lease origin feat/<your-initials>-<task>
```

**Warning:** Force-pushing rewrites history. Only do this on your own feature branches.

**When to use:** You pushed something by accident and need to undo it immediately.

---

### Scenario F: Supabase/Database is Broken

**Symptoms:**
- Local Supabase won't start
- Migrations fail to apply
- Database connection errors

**Solution: Reset Supabase**

```bash
# Stop Supabase
supabase stop

# Reset database (destroys local data)
supabase db reset

# Start fresh
supabase start

# Re-run migrations
supabase db push
```

**When to use:** Local Supabase instance is corrupted or migrations are in a bad state.

**Note:** This only affects your local instance, not production or team databases.

---

## Part 2: Canonical Reset Script

Use the provided reset scripts to fully reset your local environment.

### Unix/Mac: `scripts/workshop-reset.sh`

```bash
cd /path/to/origin8-phase-zero
./scripts/workshop-reset.sh
```

### Windows: `scripts/workshop-reset.ps1`

```powershell
cd C:\path\to\origin8-phase-zero
.\scripts\workshop-reset.ps1
```

### What the Reset Script Does

1. **Fetch latest from remote**
   - `git fetch origin`
2. **Reset to clean workshop base**
   - `git checkout workshop/phase-zero`
   - `git reset --hard origin/workshop/phase-zero`
3. **Clean untracked files**
   - `git clean -fd`
4. **Reinstall dependencies**
   - `cd apps/web && rm -rf node_modules && npm install`
5. **Run tests to confirm baseline**
   - `npm test`

**Expected output:**
- Working directory clean
- On branch `workshop/phase-zero`
- Dependencies installed
- Tests run (may have expected failures - check with facilitator)

**When to use:**
- Workshop facilitator calls for a group reset
- You're completely stuck and need a clean slate
- Before starting a new workshop session

---

## Part 3: Workshop Retrospective

After the workshop, gather as a team to reflect.

### Retro Questions

**What went well?**
- What processes or tools worked smoothly?
- What decisions were easy to make?
- What code patterns felt productive?

**What didn't go well?**
- Where did we get stuck?
- What caused confusion or delays?
- What structure or process was missing?

**What did we learn?**
- Technical insights?
- Process improvements?
- Team dynamics?

**Action items for next time:**
- Changes to repo structure?
- Additional documentation needed?
- Tooling or scripts to add?
- Facilitator adjustments?

### Document Retro Outcomes

Create a retro file:

```bash
cd docs/workshop

# Create retro notes
touch <date>-retro.md

# Fill in:
# - Date and attendees
# - What went well
# - What didn't go well
# - Lessons learned
# - Action items
```

**Template:**

```markdown
# Workshop Retrospective: <date>

**Attendees:** Roy, Todd, Maxi  
**Facilitator:** <name>  
**Duration:** <hours>

## What Went Well
- Item 1
- Item 2

## What Didn't Go Well
- Item 1
- Item 2

## Lessons Learned
- Lesson 1
- Lesson 2

## Action Items
- [ ] Action item 1 (owner: <name>)
- [ ] Action item 2 (owner: <name>)

## Decisions Made
- Link to ADR-NNN
- Link to ADR-MMM

## Next Steps
- Task 1
- Task 2
```

---

## Part 4: Post-Workshop Archival

After the workshop, archive the workshop branch and move forward.

### Archive Workshop Branch

```bash
# From workshop/phase-zero branch
git checkout workshop/phase-zero

# Tag the final state
git tag workshop-phase-zero-<date>
git push origin workshop-phase-zero-<date>

# Merge final PR to main (if not already done)
# Facilitator opens PR: workshop/phase-zero -> main
# Team reviews and merges
```

### Delete Feature Branches

```bash
# List all feature branches
git branch -a | grep feat/

# Delete local feature branches
git branch -d feat/<your-initials>-<task>

# Delete remote feature branches (GitHub offers this after PR merge)
# Or manually:
git push origin --delete feat/<your-initials>-<task>
```

### Update Main Branch Locally

```bash
# Switch to main
git checkout main

# Pull latest (includes merged workshop work)
git pull origin main
```

---

## Part 5: Preparing for Next Phase

After Phase Zero, prepare for ongoing development.

### Update Documentation

- [ ] Update README if workshop flow changed
- [ ] Add any new ADRs for decisions made during workshop
- [ ] Archive workshop docs in `docs/workshop/archive/` if desired
- [ ] Update STOP_CONDITIONS if structure rules changed

### Set Up Continuous Development

- [ ] Create `main` → `develop` branch if using GitFlow
- [ ] Add CI/CD for automated tests and deployments
- [ ] Set up branch protection rules for `main`
- [ ] Define ongoing PR/review processes
- [ ] Schedule regular team syncs

### Clean Up Temporary Files

- [ ] Delete prototypes that are no longer relevant
- [ ] Remove TODO markers from production code
- [ ] Archive or delete `.gitkeep` files that are no longer needed
- [ ] Clean up any temporary config or scripts

---

## Quick Reference

**Reset Scripts:**
- Unix/Mac: `./scripts/workshop-reset.sh`
- Windows: `.\scripts\workshop-reset.ps1`

**Common Recovery Commands:**
```bash
# Hard reset to workshop base
git reset --hard origin/workshop/phase-zero
git clean -fd

# Abort a rebase
git rebase --abort

# Clean reinstall deps
rm -rf node_modules package-lock.json && npm install

# Force push (feature branches only!)
git push --force-with-lease
```

**When to Ask for Help:**
- You've tried recovery steps and still stuck
- You're not sure if what you're doing is safe
- You need to force-push to a shared branch (DON'T - ask facilitator)
- Data loss risk (always ask first)

**Emergency Contact:**
- Facilitator: <contact info>
- GitHub repo: <repo URL>
- Slack/Discord: <channel>
