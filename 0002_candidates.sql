create table if not exists public.candidates (
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  first_name text not null,
  last_name text not null,
  gender text,
  date_of_birth date not null,
  passport_number text not null,
  phone_number text not null,
  email text,
  origin_country text not null,
  destination_country text not null,
  current_status text not null default 'draft',
  created_by uuid references public.users(user_id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (company_id, passport_number)
);

create index if not exists idx_candidates_company_id on public.candidates(company_id);
create index if not exists idx_candidates_destination_country on public.candidates(destination_country);
