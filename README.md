# AL-HIMMA International

AL-HIMMA International is a multi-tenant global recruitment SaaS platform with strict document verification workflows, subscription-controlled access, financial ledgering, and multilingual operations.

## Stack

- Frontend: React, Vite, TypeScript, Tailwind CSS, Zustand, Zod, Recharts, i18next
- Backend: Supabase Postgres + RLS + Storage + Edge Functions
- Billing: Stripe subscription lifecycle webhooks
- AI: OpenAI-enhanced candidate-job matching in an edge function

## Core Guarantees

- Workflow Gate: candidates cannot advance until required documents are verified
- Multi-tenancy: every data access is scoped by `company_id` via RLS
- Atomic uploads: if document metadata insert fails, the uploaded file is deleted
- Subscription guards: inactive companies are blocked and redirected to billing

## Local Development

1. Install dependencies:

```bash
npm install
```

2. Configure environment variables in `.env`:

```env
VITE_SUPABASE_URL=...
VITE_SUPABASE_ANON_KEY=...
```

3. Run app:

```bash
npm run dev
```

4. Build for production:

```bash
npm run build
```

## Supabase

Run SQL migrations in `supabase/migrations` in order:

- `0001_init.sql` ... `0009_rls_policies.sql`

Edge functions:

- `ai-match`: candidate-job fit score
- `stripe-webhook`: subscription activation/deactivation sync
- `public-track`: passport status lookup with rate limiting

## Deployment

- Vercel SPA routing is configured in `vercel.json`.
- Configure Supabase and Stripe secrets in your environment before production rollout.
