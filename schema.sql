create table public.admins(user_id uuid primary key references auth.users(id));
create table public.reports(id uuid primary key default gen_random_uuid(), owner uuid not null references auth.users(id), kind text not null check(kind in ('scam','lost')), number text not null, details text not null check(length(details) between 1 and 1000), status text not null default 'pending' check(status in ('pending','reviewed','dismissed')), created_at timestamptz not null default now());
alter table public.admins enable row level security;
alter table public.reports enable row level security;
revoke all on public.admins,public.reports from anon,authenticated;
grant select on public.admins to authenticated;
grant select on public.reports to authenticated;
grant insert(owner,kind,number,details) on public.reports to authenticated;
grant update(status) on public.reports to authenticated;
create policy own_admin on public.admins for select to authenticated using(user_id=auth.uid());
create policy read_reports on public.reports for select to authenticated using(owner=auth.uid() or exists(select 1 from public.admins where user_id=auth.uid()));
create policy create_report on public.reports for insert to authenticated with check(owner=auth.uid() and status='pending');
create policy review_report on public.reports for update to authenticated using(exists(select 1 from public.admins where user_id=auth.uid())) with check(exists(select 1 from public.admins where user_id=auth.uid()));
-- Add administrators manually using the SQL editor after verifying their user UUID.
