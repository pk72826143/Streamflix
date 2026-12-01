create table if not exists public.iptv_providers_v2(id uuid primary key default gen_random_uuid(), name text not null, kind text not null check(kind in ('xtream','m3u')), secret text not null, enabled boolean default true);
create table if not exists public.iptv_items_v2(id text primary key, provider uuid not null references public.iptv_providers_v2 on delete cascade, kind text not null, name text not null, category text not null default 'Other', season text, episode text, parent text, visible boolean not null default false, playback text, source text);
alter table public.iptv_providers_v2 enable row level security;
alter table public.iptv_items_v2 enable row level security;
revoke all on public.iptv_providers_v2, public.iptv_items_v2 from anon, authenticated;
grant all on public.iptv_providers_v2, public.iptv_items_v2 to service_role;
create index if not exists iptv_items_provider on public.iptv_items_v2(provider);
