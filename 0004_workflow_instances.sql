create table if not exists public.workflow_instances (
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  candidate_id uuid not null references public.candidates(id) on delete cascade,
  template_id uuid not null references public.workflow_templates(id),
  template_version integer not null,
  current_step_order integer not null default 1,
  status text not null default 'in_progress',
  started_at timestamptz not null default now(),
  completed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (candidate_id),
  constraint workflow_instances_template_version_check check (template_version > 0)
);

create index if not exists idx_workflow_instances_company_id on public.workflow_instances(company_id);
create index if not exists idx_workflow_instances_candidate_id on public.workflow_instances(candidate_id);
