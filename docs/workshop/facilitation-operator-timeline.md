# Phase Zero Facilitation Operator Timeline

**Format**: Minute-by-minute execution control script  
**Audience**: Facilitator only  
**Use**: Live session operator timeline — what to say, check, and when to intervene

```mermaid
flowchart TD
  t0["T0_IntroSetup (0-15min)"] --> t1["T15_Phase1Assessment (15-75min)"]
  t1 --> t2["T75_Phase2Decision (75-135min)"]
  t2 --> t3["T135_Phase3Initialization (135-195min)"]
  t3 --> t4["T195_RetroWrap (195-225min)"]
```

---

## How to Read This Script

Each row contains:
- **Time**: `T+MM–MM` (minutes from session start)
- **Say**: Exact or near-exact facilitator utterance
- **Check**: Observable to verify or monitor
- **If/Intervene**: Conditional trigger and action

No explanations. Only execution control.

---

## T+00–15: Intro & Setup

| Time | Say | Check | If/Intervene |
|------|-----|-------|--------------|
| T+00–02 | "We're here to decide: salvage or rebuild. We have 3.5 hours. Let's start." | Attendance: Roy, Todd, Maxi present. Audio/video clear. | If someone missing at T+02: ping channel, decide go/no-go. |
| T+02–05 | "Hard rules: no commits to main, only edit in allowed lanes. Read README section 0 now if you haven't." | Screen share README or paste link in chat. | If questions about lanes: "Park it. We'll clarify when we start coding at T+135." |
| T+05–07 | "Verify: you're on `workshop/phase-zero` branch, `npm install` completed, `npm test` runs." | Round-robin verbal confirms or Slack emoji reactions. | If >1 person blocked: "5-minute group debug, agenda pauses." |
| T+07–10 | "Create throwaway branch `feat/<your-initials>-dry-run` now. Push to confirm access." | Check GitHub branches view or ask for verbal confirms. | If push fails for anyone: troubleshoot SSH/token immediately. |
| T+10–12 | "Setup gate: raise hand if you cannot run `npm test` without errors." | Count hands. | If ≥1 hand: pair them with someone who's green, timebox 3 minutes. |
| T+12–15 | "Setup complete. Phase 1 starts at T+15. Open the Lovable codebase now." | Everyone has codebase visible (screen share spot-check). | If someone can't find it: share path in chat, move on. |

---

## T+15–75: Phase 1 – Assessment

| Time | Say | Check | If/Intervene |
|------|-----|-------|--------------|
| T+15–17 | "First impressions: what's the first thing that looks wrong or confusing?" | At least one concrete statement from each person. | If silence: "Roy, what do you see?" |
| T+17–25 | "Todd, walk us through the backend structure for 5 minutes. Point out pain points." | Todd is speaking, others are following. | If Todd goes into deep implementation: "Bookmark that. High-level only." |
| T+25–27 | "Checkpoint: we have 3 backend pain points captured. If not, state them now." | Check your notes or shared doc has ≥3 bullets. | If <3 bullets: "Give me one more pain point each, 30 seconds." |
| T+27–35 | "Roy, walk us through the frontend structure for 5 minutes. Point out pain points." | Roy is speaking, screen-sharing code. | If Roy gets stuck: "What's the worst file or component?" |
| T+35–37 | "Checkpoint: we have 3 frontend pain points captured." | Check your notes or shared doc has ≥3 bullets. | If <3 bullets: force one more from each person. |
| T+37–45 | "Maxi, walk us through data access and where product flow breaks for 5 minutes." | Maxi is speaking, referencing DB or API. | If Maxi unsure: "Todd, help Maxi with the data layer." |
| T+45–50 | "Stop. I'm categorizing pain points now: architecture, code quality, data, tooling." | Share screen with categorized list. | If categories don't make sense: collapse to "Keep" vs "Trash" buckets. |
| T+50–55 | "For each category: salvageable or irredeemable? Vote now." | Each person states Keep/Trash for each category. | If no consensus on a category: mark as "Contested" and move on. |
| T+55–60 | "Write down the salvageable list and irredeemable list in `docs/workshop/phase-zero-assessment-notes.md`." | File exists and has 2 lists with ≥3 items each. | If no one is typing: "Todd, you type. Everyone dictate bullets." |
| T+60–65 | "Checkpoint: we have concrete lists. Read them back now." | Someone reads aloud both lists. | If lists are vague: "Give me file paths or component names, not adjectives." |
| T+65–70 | "Final question: on a scale of 1–10, how bad is this codebase? Each person, one number." | Three numbers stated. | If all numbers >7: "REBUILD is likely." If all <4: "SALVAGE is likely." Otherwise: "Contested." |
| T+70–75 | "Phase 1 complete. Break for 5 minutes. Back at T+75 sharp." | Timer set, people step away. | If someone keeps working: "Hard stop. Break now." |

---

## T+75–135: Phase 2 – Decision

| Time | Say | Check | If/Intervene |
|------|-----|-------|--------------|
| T+75–77 | "Phase 2: decide salvage or rebuild. State the options out loud now." | Each person says "salvage" or "rebuild" as options. | If confusion: "Those are the only two choices. Pick one by end of this phase." |
| T+77–85 | "Build decision matrix: time, risk, cost. Start with SALVAGE time estimate." | Whiteboard or doc visible with matrix skeleton. | If no one starts: "Roy, how long to salvage? Weeks or months?" |
| T+85–95 | "Now SALVAGE risk: what could go wrong?" | ≥2 risks listed under SALVAGE. | If generic answers: "Give me a specific scenario where salvage fails." |
| T+95–105 | "Now REBUILD time and risk. Same drill." | ≥2 bullets under REBUILD for time and risk. | If stalled: "Todd, REBUILD would take how long?" |
| T+105–110 | "Checkpoint: matrix has 6+ bullets total. If not, fill gaps now." | Visual inspection of matrix. | If <6 bullets: "Each person adds one more bullet to any cell. 30 seconds." |
| T+110–115 | "Tentative decision poll: salvage or rebuild? Show of hands." | Count hands for each option. | If unanimous: proceed. If split: "Who's on the fence?" |
| T+115–120 | "Objections round: state your concern or pass. Todd first." | Each person speaks or explicitly passes. | If major objection: timebox 3 minutes to address, then re-poll. |
| T+120–125 | "Decision locked. State it in one sentence now." | Someone states decision clearly. | If no clear statement: "I'll state it: we are [SALVAGE/REBUILD] because [reason]. Agree?" |
| T+125–135 | "Writing ADR now: `docs/adr/ADR-001-salvage-vs-rebuild.md`. Status, Context, Decision, Consequences." | File created and visible in editor. | If no one typing: "Maxi, open the file. Everyone dictates sections." |
| T+135 | "ADR complete. Phase 2 done. Phase 3 starts now: we execute the decision." | ADR file committed or at least saved. | If not committed: "Commit it now. 1 minute." |

---

## T+135–195: Phase 3 – Initialization / Execution

| Time | Say | Check | If/Intervene |
|------|-----|-------|--------------|
| T+135–140 | "Create your feature branch: `feat/<initials>-<task>`. Name your task now." | Each person states their task name. | If duplicate tasks: "Roy and Todd, coordinate. Pick different tasks." |
| T+140–145 | "Branch created and pushed? Show green check or raise hand if blocked." | GitHub branches view shows 3 new branches. | If someone stuck on branch: screenshare and debug immediately. |
| T+145–155 | "Pick one file in allowed lanes to edit. State the file path out loud." | Each person states a file path in `apps/web/src/features/workshop-outcome/` or tests. | If someone picks wrong lane: "That's off-limits. README section 3. Pick again." |
| T+155–165 | "Make one meaningful change and commit. Commit message format: `feat:` or `fix:` or `test:`." | GitHub commits view shows ≥1 new commit per person. | If no commits at T+165: "Commit what you have, even if incomplete. 2 minutes." |
| T+165–170 | "Open Draft PR to `workshop/phase-zero` now. Base: workshop/phase-zero, compare: your branch." | GitHub PRs view shows 3 draft PRs. | If someone can't open PR: screenshare, walk through steps. |
| T+170–175 | "Fill PR template checkboxes. Minimum: task description and 'only touches allowed lanes'." | Spot-check one PR for template completion. | If template blank: "Stop. Fill the template first. It's required." |
| T+175–180 | "Review cycle: pick someone else's PR. Leave 2 comments: 1 praise, 1 improvement." | Each person assigned to review one other PR. | If no reviews started: "Roy reviews Todd, Todd reviews Maxi, Maxi reviews Roy. Go." |
| T+180–185 | "Checkpoint: each PR has ≥1 comment. If not, add one now." | GitHub PR comments visible. | If zero comments on any PR: "Reviewer, leave a comment now or I will." |
| T+185–190 | "Address review feedback or mark PR ready for review if approved." | At least one PR marked "Ready for Review". | If all still draft: "Someone mark theirs ready. Tests pass?" |
| T+190–195 | "I'm merging one PR now as demonstration. Watch for conflicts." | Facilitator merges one PR to `workshop/phase-zero`. | If merge conflict: screenshare resolution live as teaching moment. |

---

## T+195–225: Retro & Wrap

| Time | Say | Check | If/Intervene |
|------|-----|-------|--------------|
| T+195–200 | "Retro: what went well? One item each, 30 seconds." | Each person states one positive. | If silence: "Roy, start." |
| T+200–205 | "What didn't go well? One item each, 30 seconds." | Each person states one improvement. | If blame starts: "Focus on process, not people." |
| T+205–210 | "Lessons learned? One each." | Each person states one lesson. | If generic: "What would you do differently next time?" |
| T+210–215 | "Action items for next session: who owns what?" | At least 2 action items with owner names. | If no actions: "Post-workshop: final PR to main. Who does it?" |
| T+215–218 | "Local state check: branches merged, parked, or clearly labeled? Raise hand if broken." | Count hands. | If ≥1 hand: "Run `./scripts/workshop-reset.sh` now. 3 minutes." |
| T+218–222 | "Document retro in `docs/workshop/<date>-retro.md` now." | File created with attendees and 3 sections filled. | If no one typing: "I'll dictate, someone type." |
| T+222–225 | "Next steps: final PR to main after all individual PRs merge. Session ends in 3 minutes." | Everyone acknowledges next steps. | If questions: answer briefly, defer detailed planning to async. |
| T+225 | "Workshop complete. Thank you. Async follow-up in Slack/Discord." | End call. | Post-call: verify ADR and retro files committed. |

---

## Emergency Interventions (Use Any Time)

| Scenario | Say | Check | Action |
|----------|-----|-------|--------|
| Scope creep: participant wants to refactor entire codebase | "Park it. Add to 'Future Work' in ADR. Stay on assigned task." | Task is back within allowed lanes. | If persists: "I'm moving you to a different task." |
| Participant blocked >10 minutes | "Who's stuck? State the blocker in one sentence." | Blocker identified. | Assign pair partner or timebox a 5-minute solution attempt. |
| Argument between participants | "Time-out. Each person: state your position in 30 seconds, no rebuttals." | Both sides heard. | If unresolved: "I'm making the call: [decision]. Log disagreement in ADR Consequences." |
| Setup breaks mid-session | "Group reset: everyone run `./scripts/workshop-reset.sh`. 10-minute pause." | All participants back to clean state. | Resume agenda at nearest checkpoint. |
| Running >15 minutes behind | "Time check: we're behind. Cutting [lowest-priority phase segment]. Adjust expectations." | Team acknowledges shortened agenda. | Skip least critical segment, proceed to next checkpoint. |

---

## Quick Reference

**Edit Lanes** (README §3):
- ✅ `apps/web/src/features/workshop-outcome/`
- ✅ `apps/web/__tests__/workshop-outcome.test.ts`
- ✅ `prototypes/` (<50 lines)
- ✅ `docs/adr/`, `docs/workshop/`
- ❌ Everything else

**Commands**:
- Setup check: `cd apps/web && npm test`
- Reset: `./scripts/workshop-reset.sh` or `.ps1`
- Type check: `npx tsc --noEmit`

**Key Files**:
- Assessment notes: `docs/workshop/phase-zero-assessment-notes.md`
- Decision ADR: `docs/adr/ADR-001-salvage-vs-rebuild.md`
- Retro: `docs/workshop/<date>-retro.md`

**Checkpoints**:
- T+15: Setup gate passed
- T+75: Assessment complete, lists documented
- T+135: Decision locked, ADR written
- T+195: At least one PR merged
- T+225: Retro documented, next steps clear
