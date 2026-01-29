# Stack Reference

## Frontend
- **Language:** TypeScript (strict mode)
- **Framework:** React 18+
- **Build Tool:** Vite
- **Data Fetching:** TanStack Query (React Query)
- **Styling:** Tailwind CSS
- **Testing:** Vitest (unit), Playwright (e2e)

## Backend
- **Database:** Supabase PostgreSQL (102 tables)
- **Auth:** Supabase Auth
- **API:** Supabase Edge Functions
- **Security:** Row Level Security (RLS)

## Tools
- **Version Control:** Git, GitHub
- **IDE:** Cursor
- **AI Assistant:** Cursor Agent with custom skills

## Dependencies Management
- **Package Manager:** npm (or pnpm/yarn if configured)
- **Lock Files:** Must not be edited manually

## Architecture Patterns
- **Monorepo:** Single repo with `apps/` and `packages/`
- **Feature-First:** Features organized by domain, not by layer
- **SOLID Principles:** See `.agents/skills/solid/`

## Additional Resources
- Vercel best practices: `.agents/skills/vercel-react-best-practices/`
- Supabase patterns: `.agents/skills/supabase-postgres-best-practices/`
