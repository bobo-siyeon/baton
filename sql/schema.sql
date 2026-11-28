-- 바통 BATON — Supabase 스키마 (프로젝트 SQL Editor에서 한 번 실행)
-- 프론트엔드(index.html)에는 publishable(anon) key만 들어갑니다.

create table if not exists public.posts (
    id uuid primary key default gen_random_uuid(),
    created_at timestamptz not null default now(),
    topic text not null check (topic in ('beaver','ai','daily')),
    author_name text not null check (char_length(author_name) between 1 and 20),
    city text not null check (char_length(city) between 1 and 40),
    country_code text not null check (char_length(country_code) = 2),
    lat double precision not null check (lat between -90 and 90),
    lng double precision not null check (lng between -180 and 180),
    body_ko text not null check (char_length(body_ko) between 1 and 600),
    body_en text not null check (char_length(body_en) between 1 and 600),
    photo_url text check (photo_url is null or char_length(photo_url) <= 400)
  );
create index if not exists posts_topic_created_idx on public.posts (topic, created_at desc);
alter table public.posts enable row level security;
create policy "baton read" on public.posts for select using (true);
create policy "baton insert" on public.posts for insert with check (true);
grant select, insert on public.posts to anon, authenticated;
-- 같은 이름으로 15초에 한 번만 (도배 방지)
create or replace function public.baton_rate_limit()
returns trigger language plpgsql security definer set search_path = public as $fn$
begin
  if exists (
      select 1 from public.posts
      where author_name = new.author_name
        and created_at > now() - interval '15 seconds'
    ) then
    raise exception 'too soon';
  end if;
  return new;
end $fn$;

drop trigger if exists baton_rate on public.posts;
create trigger baton_rate before insert on public.posts
  for each row execute function public.baton_rate_limit();

-- 사진 버킷 baton-photos (public, 5MB, 이미지 3종)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('baton-photos', 'baton-photos', true, 5242880, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update
  set public = true, file_size_limit = 5242880,
      allowed_mime_types = array['image/jpeg','image/png','image/webp'];

create policy "baton photos read" on storage.objects for select using (bucket_id = 'baton-photos');
create policy "baton photos upload" on storage.objects for insert with check (bucket_id = 'baton-photos');

