alter table public.companies enable row level security;
alter table public.users enable row level security;
alter table public.subscriptions enable row level security;
alter table public.candidates enable row level security;
alter table public.workflow_templates enable row level security;
alter table public.workflow_template_steps enable row level security;
alter table public.workflow_instances enable row level security;
alter table public.candidate_documents enable row level security;
alter table public.invoices enable row level security;
alter table public.audit_logs enable row level security;

drop policy if exists companies_company_scope on public.companies;
create policy companies_company_scope on public.companies
for all
using (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = companies.id
  )
)
with check (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = companies.id
  )
);

drop policy if exists users_company_scope on public.users;
create policy users_company_scope on public.users
for all
using (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = users.company_id
  )
)
with check (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = users.company_id
  )
);

drop policy if exists subscriptions_company_scope on public.subscriptions;
create policy subscriptions_company_scope on public.subscriptions
for all
using (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = subscriptions.company_id
  )
)
with check (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = subscriptions.company_id
  )
);

drop policy if exists candidates_company_scope on public.candidates;
create policy candidates_company_scope on public.candidates
for all
using (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = candidates.company_id
  )
)
with check (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = candidates.company_id
  )
);

drop policy if exists workflow_templates_company_scope on public.workflow_templates;
create policy workflow_templates_company_scope on public.workflow_templates
for all
using (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = workflow_templates.company_id
  )
)
with check (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = workflow_templates.company_id
  )
);

drop policy if exists workflow_template_steps_company_scope on public.workflow_template_steps;
create policy workflow_template_steps_company_scope on public.workflow_template_steps
for all
using (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = workflow_template_steps.company_id
  )
)
with check (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = workflow_template_steps.company_id
  )
);

drop policy if exists workflow_instances_company_scope on public.workflow_instances;
create policy workflow_instances_company_scope on public.workflow_instances
for all
using (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = workflow_instances.company_id
  )
)
with check (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = workflow_instances.company_id
  )
);

drop policy if exists candidate_documents_company_scope on public.candidate_documents;
create policy candidate_documents_company_scope on public.candidate_documents
for all
using (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = candidate_documents.company_id
  )
)
with check (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = candidate_documents.company_id
  )
);

drop policy if exists invoices_company_scope on public.invoices;
create policy invoices_company_scope on public.invoices
for all
using (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = invoices.company_id
  )
)
with check (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = invoices.company_id
  )
);

drop policy if exists audit_logs_company_scope on public.audit_logs;
create policy audit_logs_company_scope on public.audit_logs
for all
using (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = audit_logs.company_id
  )
)
with check (
  auth.uid() in (
    select u.user_id
    from public.users u
    where u.company_id = audit_logs.company_id
  )
);
