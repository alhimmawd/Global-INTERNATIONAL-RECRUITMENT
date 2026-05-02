create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists trg_companies_updated_at on public.companies;
create trigger trg_companies_updated_at
before update on public.companies
for each row execute function public.set_updated_at();

drop trigger if exists trg_users_updated_at on public.users;
create trigger trg_users_updated_at
before update on public.users
for each row execute function public.set_updated_at();

drop trigger if exists trg_subscriptions_updated_at on public.subscriptions;
create trigger trg_subscriptions_updated_at
before update on public.subscriptions
for each row execute function public.set_updated_at();

drop trigger if exists trg_candidates_updated_at on public.candidates;
create trigger trg_candidates_updated_at
before update on public.candidates
for each row execute function public.set_updated_at();

drop trigger if exists trg_workflow_templates_updated_at on public.workflow_templates;
create trigger trg_workflow_templates_updated_at
before update on public.workflow_templates
for each row execute function public.set_updated_at();

drop trigger if exists trg_workflow_template_steps_updated_at on public.workflow_template_steps;
create trigger trg_workflow_template_steps_updated_at
before update on public.workflow_template_steps
for each row execute function public.set_updated_at();

drop trigger if exists trg_workflow_instances_updated_at on public.workflow_instances;
create trigger trg_workflow_instances_updated_at
before update on public.workflow_instances
for each row execute function public.set_updated_at();

drop trigger if exists trg_candidate_documents_updated_at on public.candidate_documents;
create trigger trg_candidate_documents_updated_at
before update on public.candidate_documents
for each row execute function public.set_updated_at();

drop trigger if exists trg_invoices_updated_at on public.invoices;
create trigger trg_invoices_updated_at
before update on public.invoices
for each row execute function public.set_updated_at();
