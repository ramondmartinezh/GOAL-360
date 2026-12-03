create table public.national_members(user_id uuid primary key references auth.users(id) on delete cascade);
alter table public.national_members enable row level security;
create policy own_membership on public.national_members for select to authenticated using (user_id=auth.uid());
create table public.records(id uuid primary key default gen_random_uuid(), module text not null check(module in ('tasks','coverage','incidents','training','diagnostics','evidence','reports')), title text not null, region text,district text,modality text,owner text,due date,state text not null check(state in ('Pendiente','En proceso','Completada')),evidence text,notes text,created_at timestamptz default now());
alter table public.records enable row level security;
create policy national_read on public.records for select to authenticated using (exists(select 1 from public.national_members where user_id=auth.uid()));
create policy national_insert on public.records for insert to authenticated with check (exists(select 1 from public.national_members where user_id=auth.uid()));
create policy national_update on public.records for update to authenticated using (exists(select 1 from public.national_members where user_id=auth.uid())) with check (exists(select 1 from public.national_members where user_id=auth.uid()));
revoke all on public.records,public.national_members from anon;
