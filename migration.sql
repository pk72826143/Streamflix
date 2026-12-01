-- Run in existing Supabase project; does not replace your existing catalog.
create table if not exists public.tmdb_titles (
  media_type text not null check (media_type in ('movie','tv')),
  tmdb_id bigint not null,
  title text not null,
  description text not null default '',
  poster text,
  original_language text,
  release_date text,
  popularity double precision not null default 0,
  updated_at timestamptz not null default now(),
  primary key(media_type,tmdb_id)
);
alter table public.tmdb_titles enable row level security;
revoke all on public.tmdb_titles from anon, authenticated;
grant select on public.tmdb_titles to anon, authenticated;
grant all on public.tmdb_titles to service_role;
drop policy if exists tmdb_public_read on public.tmdb_titles;
create policy tmdb_public_read on public.tmdb_titles for select to anon,authenticated using(true);
create index if not exists tmdb_popularity on public.tmdb_titles(popularity desc,media_type,tmdb_id);
