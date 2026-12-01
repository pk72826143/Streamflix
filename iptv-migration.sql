create table if not exists public.iptv_channels (
 id text primary key, provider text not null, name text not null, category text not null default 'Other', logo text, visible boolean not null default false, playback text, sort_order integer not null default 0, available boolean not null default true, language text, country text, epg_id text
);
alter table public.iptv_channels enable row level security;
revoke all on public.iptv_channels from anon, authenticated;
grant select on public.iptv_channels to anon, authenticated;
grant update, delete on public.iptv_channels to authenticated;
drop policy if exists iptv_read on public.iptv_channels;
create policy iptv_read on public.iptv_channels for select using ((visible and available and playback is not null) or auth.uid() = 'ff7cd152-bed8-4fba-bde8-1ba204900bc0'::uuid);
drop policy if exists iptv_update on public.iptv_channels;
create policy iptv_update on public.iptv_channels for update using (auth.uid() = 'ff7cd152-bed8-4fba-bde8-1ba204900bc0'::uuid) with check (auth.uid() = 'ff7cd152-bed8-4fba-bde8-1ba204900bc0'::uuid);
drop policy if exists iptv_delete on public.iptv_channels;
create policy iptv_delete on public.iptv_channels for delete using (auth.uid() = 'ff7cd152-bed8-4fba-bde8-1ba204900bc0'::uuid);
