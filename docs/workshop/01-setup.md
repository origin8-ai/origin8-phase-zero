# Workshop Setup Guide

**Time:** 10–15 minutes  
**Goal:** Verify your environment is ready before starting the exercise

---

## Prerequisites

### Required Software

Check that you have these installed:

```bash
# Check Node.js version (need 18+)
node --version

# Check npm
npm --version

# Check Git
git --version

# Check Cursor is installed
# (open Cursor IDE and verify it launches)
```

**Required versions:**
- Node.js: 18.0.0 or higher
- npm: 9.0.0 or higher
- Git: 2.30.0 or higher
- Cursor: Latest version

### GitHub Access

- [ ] You have a GitHub account
- [ ] You can access the Origin8 repository
- [ ] Your SSH key or personal access token is configured
- [ ] Test: `git ls-remote <repo-url>` succeeds

---

## Clone and Branch Setup

### 1. Clone the Repository

```bash
# Clone via SSH (recommended)
git clone git@github.com:<org>/origin8-phase-zero.git

# OR via HTTPS
git clone https://github.com/<org>/origin8-phase-zero.git

cd origin8-phase-zero
```

### 2. Verify Workshop Branch Exists

```bash
# List all branches
git branch -a

# You should see: remotes/origin/workshop/phase-zero
```

### 3. Checkout Workshop Branch

```bash
git checkout workshop/phase-zero
git pull origin workshop/phase-zero
```

### 4. Create Your Feature Branch

```bash
# Replace <your-initials> and <task> with your actual values
# Example: feat/rm-implement-validation
git checkout -b feat/<your-initials>-<task>
```

### 5. Configure Git Identity

```bash
# Set your name and email (if not already configured globally)
git config user.name "Your Name"
git config user.email "your.email@example.com"

# Verify
git config user.name
git config user.email
```

---

## Install Dependencies

### 1. Navigate to Web App

```bash
cd apps/web
```

### 2. Install Dependencies

```bash
npm install
```

**Expected:** No errors, all packages installed successfully

**Troubleshooting:**
- If you see peer dependency warnings, that's usually OK
- If you see EACCES errors on Unix/Mac, do NOT use sudo - fix your npm permissions
- If you see network errors, check your internet connection and npm registry access

### 3. Verify Package Lock

```bash
# Verify package-lock.json was created (or updated)
ls -la package-lock.json  # Unix/Mac
dir package-lock.json     # Windows
```

---

## Run Preflight Checks

### Option A: Automated Script (Recommended)

```bash
# From repo root
cd ../..  # Go back to repo root

# On Unix/Mac
./scripts/preflight-check.sh

# On Windows PowerShell
.\scripts\preflight-check.ps1
```

### Option B: Manual Checks

If the script doesn't exist yet or you prefer manual checks:

```bash
cd apps/web

# 1. Check TypeScript compilation
npx tsc --noEmit

# Expected: No errors (or only baseline errors documented by facilitator)

# 2. Run tests
npm test

# Expected: Tests run (may have baseline failures - that's expected)

# 3. Check Git status
git status

# Expected: On branch feat/<your-initials>-<task>
# Expected: Working tree clean (or only package-lock.json changes)
```

---

## Verify Your Setup

Complete this checklist before moving to individual work:

### Environment
- [ ] Node.js 18+ installed
- [ ] npm installed and working
- [ ] Git installed and configured
- [ ] Cursor IDE installed
- [ ] GitHub access confirmed

### Repository
- [ ] Repository cloned locally
- [ ] On branch `feat/<your-initials>-<task>`
- [ ] Can see `workshop/phase-zero` branch
- [ ] Working directory is clean

### Dependencies
- [ ] `apps/web/node_modules/` exists
- [ ] `apps/web/package-lock.json` exists
- [ ] No errors from `npm install`

### Code & Tests
- [ ] TypeScript compiles (`npx tsc --noEmit` in apps/web)
- [ ] Tests run (`npm test` in apps/web)
- [ ] You understand which tests are expected to fail (ask facilitator)

### Permissions
- [ ] Can create branches
- [ ] Can commit locally
- [ ] Can push to origin (test with empty commit if needed)

---

## Troubleshooting

### "npm install" Fails

**Symptom:** Errors during dependency installation

**Solutions:**
1. Delete `node_modules/` and `package-lock.json`, try again:
   ```bash
   rm -rf node_modules package-lock.json  # Unix/Mac
   npm install
   ```
2. Clear npm cache:
   ```bash
   npm cache clean --force
   npm install
   ```
3. Check Node version: must be 18+
4. Check network/firewall: npm registry must be accessible

### "git push" Permission Denied

**Symptom:** Cannot push to GitHub

**Solutions:**
1. Verify GitHub access: `git ls-remote <repo-url>`
2. Check SSH key: `ssh -T git@github.com`
3. Or use HTTPS with personal access token
4. Verify you're on your feature branch: `git branch`

### TypeScript Errors

**Symptom:** `tsc --noEmit` shows errors

**Solutions:**
1. Check if errors are in allowed files (workshop-outcome feature) - that's expected
2. If errors are in `.agents/`, `.cursor/`, or `docs/`, do NOT edit those files
3. Ask facilitator if errors are baseline or need fixing

### Wrong Branch

**Symptom:** You're on `main` or wrong branch

**Solution:**
```bash
# Save your work if any
git stash

# Switch to correct branch
git checkout workshop/phase-zero
git checkout -b feat/<your-initials>-<new-task>

# Restore your work
git stash pop
```

---

## Ready to Start

Once all checkboxes above are complete:
1. Confirm with facilitator that your setup is complete
2. Get your assigned task/issue
3. Proceed to [02-execution-flow.md](02-execution-flow.md)

---

## Quick Reference

**Repo root:** `origin8-phase-zero/`  
**App directory:** `apps/web/`  
**Your edit lane:** `apps/web/src/features/workshop-outcome/`  
**Test file:** `apps/web/__tests__/workshop-outcome.test.ts`

**Commands:**
- Run tests: `cd apps/web && npm test`
- Type check: `cd apps/web && npx tsc --noEmit`
- Reset: See `scripts/workshop-reset.sh` or `.ps1`
