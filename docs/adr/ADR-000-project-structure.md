# ADR-000: Project Structure Decision

**Status:** Accepted  
**Date:** 2026-01-29  
**Deciders:** Roy, Todd, Maxi  

## Context

This repository serves dual purposes:
1. **Phase Zero Workshop** - Documentation and decision-making
2. **Development Repository** - Will become the codebase if team decides to rebuild

The project structure needs to:
- Support workshop activities (documentation, ADRs, prototypes)
- Provide a clear skeleton for application code to prevent ad-hoc placement
- Follow feature-first architecture principles (SOLID)
- Be compatible with multiple agent tools (Cursor and others)
- Scale to a monorepo structure (web app + shared packages + Supabase)

**Constraints:**
- 3-person team (Roy: frontend, Todd: backend, Maxi: product)
- Stack: TypeScript, React, Vite, TanStack Query, Tailwind, Supabase
- Must prevent code drift and organizational debt from day one

## Decision

We adopt a **monorepo structure with feature-first organization**:

1. **Code Skeleton (Pre-Workshop)**
   - `apps/web/` - Frontend application structure
   - `packages/shared/` - Shared types/utilities
   - `supabase/` - Database migrations and config
   - `scripts/` - Build and facilitation scripts

2. **Skills Structure (Flattened)**
   - Move from nested `.agents/skills/Vercel/<skill>/` to flat `.agents/skills/<skill>/` with prefix naming
   - Ensures compatibility across different agent tools
   - Example: `vercel-react-best-practices/` instead of `Vercel/vercel-react-best-practices/`

3. **Documentation Structure**
   - `docs/adr/` - Architectural Decision Records
   - `docs/workshop/` - Meeting notes and artifacts
   - `docs/migration/` - Migration plans
   - `prototypes/` - Proof-of-concept code (<50 lines)

4. **Stop Conditions**
   - All new code must go into `apps/`, `packages/`, or `supabase/`
   - Any PR adding new directories requires ADR if structural change
   - No root-level or ad-hoc code placement

## Consequences

**Positive:**
- Clear organizational boundaries prevent code drift
- Feature-first structure aligns with SOLID principles
- Flattened skills structure ensures tool compatibility
- Skeleton exists before code is written, enforcing discipline
- Monorepo structure supports future scaling (multiple apps/packages)

**Negative:**
- Empty directories may seem premature (mitigated by `.gitkeep` files with documentation)
- Requires discipline to maintain structure (mitigated by stop conditions document)
- Slight learning curve for team members unfamiliar with monorepo patterns

**Neutral:**
- Structure is established pre-workshop, but code won't be added until post-decision
- Skills reorganization is one-time migration
- Documentation overhead increases slightly (ADRs, stop conditions)

## Alternatives Considered

1. **Workshop-only structure, add code later** - Rejected because:
   - Risk of ad-hoc code placement during rapid prototyping
   - Organizational debt accumulates quickly without guardrails
   - Team may forget to establish structure during high-pressure rebuild phase

2. **Keep nested skills structure** - Rejected because:
   - Compatibility risk with different agent tools
   - Some tools expect flat structure with prefix naming
   - Harder to share/port skills across projects

3. **Layer-first organization (controllers/services/repositories)** - Rejected because:
   - Violates feature-first principles (see `.agents/skills/solid/references/architecture.md`)
   - Changes to features require touching multiple directories
   - Lower cohesion within features

## Implementation Notes

1. **Created code skeleton directories** with `.gitkeep` files containing documentation
2. **Flattened skills structure** - moved `Vercel/*` to root of `.agents/skills/` with prefix naming
3. **Updated README.md** with Code Structure section
4. **Created `docs/STOP_CONDITIONS.md`** with structure guardrails
5. **Updated `.gitignore`** with monorepo patterns

## Success Criteria

- [ ] All new code during rebuild goes into `apps/`, `packages/`, or `supabase/`
- [ ] No root-level code files (except config files)
- [ ] Skills load correctly in Cursor and other agent tools
- [ ] Team can find code by feature, not by technical layer
- [ ] Structure scales when adding new apps or packages
