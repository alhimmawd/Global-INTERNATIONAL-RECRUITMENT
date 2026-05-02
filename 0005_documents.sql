do $$
begin
  if not exists (select 1 from pg_type where typname = 'document_status') then
    create type document_status as enum ('uploaded', 'under_review', 'verified', 'rejected');
  end if;
end $$;

create table if not exists public.candidate_documents (
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  candidate_id uuid not null references public.candidates(id) on delete cascade,
  workflow_instance_id uuid references public.workflow_instances(id) on delete set null,
  doc_type text not null,
  storage_bucket text not null,
  storage_path text not null,
  status document_status not null default 'uploaded',
  verified_at timestamptz,
  verified_by uuid references public.users(user_id),
  rejection_reason text,
  uploaded_by uuid references public.users(user_id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (company_id, candidate_id, doc_type, storage_path)
);

create index if not exists idx_candidate_documents_company_id on public.candidate_documents(company_id);
create index if not exists idx_candidate_documents_candidate_id on public.candidate_documents(candidate_id);
create index if not exists idx_candidate_documents_status on public.candidate_documents(status);
