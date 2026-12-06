-- Run this once in Supabase SQL Editor.
-- This creates the public resource catalogue and a public-read storage bucket.
-- Only signed-in users can upload/change/delete. Disable public sign-ups and create your admin user manually.

create table if not exists public.practice_resources (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 1 and 120),
  description text not null default '',
  category text not null default 'Beginner',
  file_url text not null,
  storage_path text not null,
  file_type text not null,
  published boolean not null default true,
  created_at timestamptz not null default now()
);

alter table public.practice_resources enable row level security;

drop policy if exists "Public can view published practice resources" on public.practice_resources;
create policy "Public can view published practice resources"
  on public.practice_resources for select
  using (published = true or auth.role() = 'authenticated');

drop policy if exists "Signed-in admins can insert practice resources" on public.practice_resources;
create policy "Signed-in admins can insert practice resources"
  on public.practice_resources for insert to authenticated
  with check (true);

drop policy if exists "Signed-in admins can update practice resources" on public.practice_resources;
create policy "Signed-in admins can update practice resources"
  on public.practice_resources for update to authenticated
  using (true) with check (true);

drop policy if exists "Signed-in admins can delete practice resources" on public.practice_resources;
create policy "Signed-in admins can delete practice resources"
  on public.practice_resources for delete to authenticated
  using (true);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('practice-files', 'practice-files', true, 20971520, array['application/pdf','image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do update set public = true, file_size_limit = 20971520,
  allowed_mime_types = array['application/pdf','image/jpeg','image/png','image/webp','image/gif'];

drop policy if exists "Public can view practice files" on storage.objects;
create policy "Public can view practice files" on storage.objects
  for select using (bucket_id = 'practice-files');

drop policy if exists "Signed-in admins can upload practice files" on storage.objects;
create policy "Signed-in admins can upload practice files" on storage.objects
  for insert to authenticated with check (bucket_id = 'practice-files');

drop policy if exists "Signed-in admins can update practice files" on storage.objects;
create policy "Signed-in admins can update practice files" on storage.objects
  for update to authenticated using (bucket_id = 'practice-files') with check (bucket_id = 'practice-files');

drop policy if exists "Signed-in admins can delete practice files" on storage.objects;
create policy "Signed-in admins can delete practice files" on storage.objects
  for delete to authenticated using (bucket_id = 'practice-files');
