-- Run in Supabase: SQL Editor > New query > paste ALL > Run. Safe to run again.
create table if not exists items (id text primary key, type text not null, data jsonb not null default '{}');
create table if not exists ad_stats (ad_id text primary key, views int not null default 0, clicks int not null default 0);
alter table items enable row level security;
alter table ad_stats enable row level security;

drop policy if exists "public read" on items;
drop policy if exists "admin insert" on items;
drop policy if exists "admin update" on items;
drop policy if exists "admin delete" on items;
create policy "public read" on items for select using (true);
create policy "admin insert" on items for insert to authenticated with check (true);
create policy "admin update" on items for update to authenticated using (true);
create policy "admin delete" on items for delete to authenticated using (true);

drop policy if exists "public read stats" on ad_stats;
drop policy if exists "admin delete stats" on ad_stats;
create policy "public read stats" on ad_stats for select using (true);
create policy "admin delete stats" on ad_stats for delete to authenticated using (true);

-- Visitors can only add +1 to a real ad's views or clicks, nothing else
create or replace function track_ad(p_id text, p_kind text) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not exists (select 1 from items where id = p_id and type = 'ad') then return; end if;
  insert into ad_stats (ad_id, views, clicks)
  values (p_id, (p_kind = 'view')::int, (p_kind = 'click')::int)
  on conflict (ad_id) do update set
    views = ad_stats.views + (p_kind = 'view')::int,
    clicks = ad_stats.clicks + (p_kind = 'click')::int;
end $$;
grant execute on function track_ad(text, text) to anon, authenticated;

insert into storage.buckets (id, name, public) values ('gallery', 'gallery', true) on conflict (id) do nothing;
drop policy if exists "public view pictures" on storage.objects;
drop policy if exists "admin upload pictures" on storage.objects;
drop policy if exists "admin delete pictures" on storage.objects;
create policy "public view pictures" on storage.objects for select using (bucket_id = 'gallery');
create policy "admin upload pictures" on storage.objects for insert to authenticated with check (bucket_id = 'gallery');
create policy "admin delete pictures" on storage.objects for delete to authenticated using (bucket_id = 'gallery');

-- Reader likes (one +1 per tap, only on real posts)
create table if not exists post_likes (post_id text primary key, likes int not null default 0);
alter table post_likes enable row level security;
drop policy if exists "public read likes" on post_likes;
create policy "public read likes" on post_likes for select using (true);
create or replace function like_post(p_id text) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not exists (select 1 from items where id = p_id and type = 'post') then return; end if;
  insert into post_likes (post_id, likes) values (p_id, 1)
  on conflict (post_id) do update set likes = post_likes.likes + 1;
end $$;
grant execute on function like_post(text) to anon, authenticated;
