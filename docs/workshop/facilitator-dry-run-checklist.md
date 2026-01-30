## Facilitator Dry-Run Checklist

**Audience:** Facilitator  
**Goal:** Rehearse the full Origin8 Phase Zero workshop end-to-end before participants join, so there are no surprises on the day.

```mermaid
flowchart TD
  dryRunSetup["DryRunSetup (env & tools)"] --> assessmentRehearsal["Phase1AssessmentRehearsal"]
  assessmentRehearsal --> decisionRehearsal["Phase2DecisionRehearsal"]
  decisionRehearsal --> initRehearsal["Phase3InitializationRehearsal"]
  initRehearsal --> resetDrill["ResetAndFailureDrills"]
  resetDrill --> readyForRealWorkshop["ReadyForRealWorkshop"]
```

### 1. Context & prerequisites

- [ ] **Review workshop context**: Re-read `[docs/workshop/context.md](context.md)` and the **Workshop Execution Flow** in `[docs/workshop/02-execution-flow.md](02-execution-flow.md)` so you can narrate the phases without notes.
- [ ] **Review facilitator role**: Re-read `.cursor/rules/workshop-facilitator.md` so you are clear on expectations (decision documentation, rapid prototyping, technical validation, standards enforcement).
- [ ] **Understand structure guardrails**: Re-read `[docs/STOP_CONDITIONS.md](../STOP_CONDITIONS.md)` and `[docs/PROJECT_STRUCTURE_ASSESSMENT.md](../PROJECT_STRUCTURE_ASSESSMENT.md)` so you can confidently block structure-violating PRs.
- [ ] **Confirm access**: You can log into GitHub, open the repo, and start a call/screen share in your chosen tool (Slack/Discord/Zoom/etc.).

---

### 2. Pre-day technical dry-run (env & tools)

#### 2.1 Repository & scripts

From a clean machine (or a fresh clone), walk through the same steps participants will follow in `[docs/workshop/01-setup.md](01-setup.md)`:

- [ ] **Clone & branch**  
  - [ ] Clone the repo (`git clone ...`) and `cd origin8-phase-zero`.  
  - [ ] Check out `workshop/phase-zero` and pull latest:
    ```bash
    git checkout workshop/phase-zero
    git pull origin workshop/phase-zero
    ```
  - [ ] Create a throwaway feature branch (e.g. `feat/facilitator-dry-run`).
- [ ] **Install & test web app**
  - [ ] From `apps/web`, run:
    ```bash
    npm install
    npm test
    npx tsc --noEmit
    ```
  - [ ] Confirm: tests run (baseline failures documented by you), TypeScript completes without unexpected errors.
- [ ] **Preflight scripts** (if present)
  - [ ] From repo root, run:
    ```bash
    ./scripts/preflight-check.sh         # Unix/Mac
    .\scripts\preflight-check.ps1       # Windows
    ```
  - [ ] Confirm: script completes and its output matches expectations in `README.md`.
- [ ] **Reset scripts**
  - [ ] From repo root, run:
    ```bash
    ./scripts/workshop-reset.sh         # Unix/Mac
    .\scripts\workshop-reset.ps1        # Windows
    ```
  - [ ] Confirm: after reset you are on `workshop/phase-zero`, working tree is clean, `apps/web` dependencies are installed, and `npm test` runs successfully.

#### 2.2 Supabase readiness

Using the patterns in `[docs/workshop/03-retro-and-reset.md](03-retro-and-reset.md)` (Scenario F):

- [ ] You can start/stop Supabase locally:
  ```bash
  supabase start
  supabase stop
  ```
- [ ] You can reset and reapply migrations without errors:
  ```bash
  supabase db reset
  supabase db push
  ```
- [ ] You know which Supabase instance the workshop will use (local vs hosted) and have credentials ready.

#### 2.3 Guardrails & lanes refresh

- [ ] You can explain, without reading, where participants **may** edit:
  - `apps/web/src/features/workshop-outcome/`
  - `apps/web/__tests__/workshop-outcome.test.ts`
  - `prototypes/` (spikes < 50 lines)
  - `docs/adr/`, `docs/workshop/`
- [ ] You can explain what is **off-limits** (from `[docs/STOP_CONDITIONS.md](../STOP_CONDITIONS.md)` and `[docs/workshop/02-execution-flow.md](02-execution-flow.md)`), including `.agents/**`, `.cursor/**`, `docs/STOP_CONDITIONS.md`, `docs/adr/ADR-000-project-structure.md`, existing `supabase/migrations/**`, and any new top-level directories.

---

### 3. Full agenda rehearsal (simulate participant flow)

Use this section to timebox a solo rehearsal of each workshop phase as if Roy, Todd, and Maxi were present.

#### 3.1 Phase 1 – Assessment rehearsal (Hour 1)

- [ ] **Narrative practice**: Practice a 5–10 minute explanation of:
  - Why the team is here (salvage vs rebuild decision).
  - How Phase 1 will run (referencing `[docs/workshop/context.md](context.md)`).
- [ ] **Assessment flow**: Outline on paper or in a scratch doc how you will:
  - Walk through the Lovable-based codebase (or a representative snapshot).
  - Surface complexity metrics or red flags.
  - Identify “salvageable vs irredeemable” components.
- [ ] **Artifacts rehearsal**:
  - [ ] Decide where live notes for Phase 1 will go (e.g. `docs/workshop/phase-zero-assessment-notes.md`).  
  - [ ] Draft a **fake** short note entry (attendees, key findings, open questions).

#### 3.2 Phase 2 – Decision rehearsal (Hour 2)

- [ ] **Decision matrix dry-run**:
  - [ ] Sketch a simple matrix (time/risk/cost) comparing SALVAGE vs REBUILD.  
  - [ ] Write sample bullet points you expect the team to raise under each axis.
- [ ] **ADR rehearsal**:
  - [ ] Choose an ADR number and file name you will use on the day (e.g. `docs/adr/ADR-001-salvage-vs-rebuild.md`).  
  - [ ] Draft a **practice** ADR using the template in `.cursor/rules/decision-templates.md` (Status/Context/Decision/Consequences).
- [ ] **Agreement capture**:
  - [ ] Practice summarizing a hypothetical unanimous decision in 1–2 sentences you could read back to the team and then paste into the ADR.

#### 3.3 Phase 3 – Initialization rehearsal (Hour 3+)

- [ ] **Branching walkthrough**:
  - [ ] Practice saying the exact commands participants will run to create `feat/<initials>-<task>` from `workshop/phase-zero`.  
  - [ ] Verify you know how to check everyone’s branches (`git branch -a`, GitHub branches view).
- [ ] **Two-path rehearsal**:
  - [ ] If **REBUILD** is chosen: List the concrete artifacts you’ll ask for in the first session (e.g. initial feature folder under `apps/web/src/features/`, first tests, baseline ADRs).  
  - [ ] If **SALVAGE** is chosen: List the concrete refactoring/cleanup tasks you’ll ask for and where code changes are allowed.
- [ ] **Execution flow alignment**:
  - [ ] Cross-check your rehearsal notes against `[docs/workshop/02-execution-flow.md](02-execution-flow.md)` to ensure your instructions to participants match the documented flow.

---

### 4. Git/PR and CI rehearsal

- [ ] **Sample feature PR**:
  - [ ] On your throwaway branch, make a trivial, reversible change in `apps/web/src/features/workshop-outcome/` (e.g. a comment).  
  - [ ] Commit with a Conventional Commit message (e.g. `chore: facilitator dry-run test change`).  
  - [ ] Push the branch and open a **Draft PR** targeting `workshop/phase-zero`.
- [ ] **PR template & structure gates**:
  - [ ] Verify the PR template appears and includes checkboxes referencing `[docs/STOP_CONDITIONS.md](../STOP_CONDITIONS.md)` and allowed edit lanes.  
  - [ ] Practice filling out the template as you expect participants to do.
- [ ] **CI expectations**:
  - [ ] Observe which GitHub Actions (if any) run on the PR and how long they take.  
  - [ ] Decide what “green enough” looks like before allowing merges during the workshop (e.g. required checks vs optional).
- [ ] **Review flow rehearsal**:
  - [ ] Practice leaving 2–3 example review comments you’d give a participant (one praise, one small improvement, one structure guardrail reminder).

---

### 5. Reset, rescue, and failure-mode rehearsal

Using `[docs/workshop/03-retro-and-reset.md](03-retro-and-reset.md)` as your playbook:

- [ ] **Local branch recovery drill**:
  - [ ] Intentionally create a messy local state (uncommitted changes, conflicting edits).  
  - [ ] Walk through Scenario A (hard reset to clean state) end-to-end, verifying you can explain each command.
- [ ] **Wrong-branch commits drill**:
  - [ ] Simulate committing to the wrong branch and then follow Scenario B to move commits to a recovery feature branch.
- [ ] **Rebase conflict drill**:
  - [ ] Start a rebase on your throwaway branch, introduce a conflict, and then use Scenario C to abort and recover.
- [ ] **Supabase failure drill**:
  - [ ] Break your local Supabase (e.g. via a bad migration) and walk through Scenario F to reset and reapply migrations.
- [ ] **Group reset playbook**:
  - [ ] Write down the exact words you’ll use to call for a **group reset** and the sequence of commands participants will run (`scripts/workshop-reset.*`).  
  - [ ] Confirm you can timebox a group reset to a predictable window (e.g. 10–15 minutes).

---

### 6. Logistics, roles, and timing checks

- [ ] **Timing plan** (align with `[docs/workshop/02-execution-flow.md](02-execution-flow.md)`):
  - [ ] Setup: 10–15 minutes  
  - [ ] Phase 1 – Assessment: ~60 minutes  
  - [ ] Phase 2 – Decision: ~60 minutes  
  - [ ] Phase 3 – Initialization: 60–90 minutes  
  - [ ] Retro & wrap-up: 20–30 minutes  
  - [ ] Buffer: Decide where you will flex time if a phase runs long.
- [ ] **Roles & communication**:
  - [ ] Decide who acts as **timekeeper** (may be you or a participant).  
  - [ ] Decide who is primary **ADR driver** (often you, but you may delegate).  
  - [ ] Decide who owns **Supabase issues** during the session (likely Todd).  
  - [ ] Verify your communication channel (Slack/Discord/etc.) and backup channel are ready, with a clear place to post links to ADRs, PRs, and notes.
- [ ] **Artifacts checklist for real workshop** (what you’ll check at the end of the day):
  - [ ] Minimum ADRs created in `docs/adr/` (including the salvage vs rebuild decision).  
  - [ ] Workshop notes file in `docs/workshop/` with attendees, decisions, and action items.  
  - [ ] At least one meaningful PR merged into `workshop/phase-zero`.  
  - [ ] Retro notes file created as per `[docs/workshop/03-retro-and-reset.md](03-retro-and-reset.md)`.

---

### 7. Dry-run completion gate

Before declaring the dry run complete, ensure:

- [ ] You have personally walked through setup, reset, and Supabase flows end-to-end.  
- [ ] You can describe each workshop phase and its concrete outputs without reading from the docs.  
- [ ] You know exactly which commands participants will run at each stage and where they’re allowed to edit.  
- [ ] You have a clear script for handling common failure modes (broken branches, CI failures, Supabase issues, full-group reset).  
- [ ] You feel confident you can keep Roy, Todd, and Maxi focused on the decision and out of structural or tooling rabbit holes.

If all boxes above are checked, you are **ready to run the real workshop**.

