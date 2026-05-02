create table if not exists public.workflow_templates (
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  name text not null,
  destination_region text not null,
  version integer not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (company_id, name, version)
);

create table if not exists public.workflow_template_steps (
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  template_id uuid not null references public.workflow_templates(id) on delete cascade,
  template_version integer not null,
  step_key text not null,
  title text not null,
  sort_order integer not null,
  required_doc_types text[] not null default '{}',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (template_id, sort_order),
  constraint workflow_template_steps_version_match
    check (template_version > 0)
);

create index if not exists idx_workflow_template_steps_template_id on public.workflow_template_steps(template_id);
