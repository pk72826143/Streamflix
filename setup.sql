-- Replace OWNER_UUID with the UUID of your manually created Auth user before running.
create table public.catalog (id integer primary key check(id=1), payload jsonb not null);
alter table public.catalog enable row level security;
grant select on public.catalog to anon, authenticated;
grant insert, update, delete on public.catalog to authenticated;
create policy catalog_read on public.catalog for select to anon, authenticated using (true);
create policy catalog_owner on public.catalog for all to authenticated using (auth.uid() = 'ff7cd152-bed8-4fba-bde8-1ba204900bc0'::uuid) with check (auth.uid() = 'ff7cd152-bed8-4fba-bde8-1ba204900bc0'::uuid);
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types) values ('thumbnails','thumbnails',true,2097152,array['image/jpeg','image/png','image/webp','image/gif']);
create policy thumbnails_owner_insert on storage.objects for insert to authenticated with check (bucket_id='thumbnails' and auth.uid()='ff7cd152-bed8-4fba-bde8-1ba204900bc0'::uuid);
