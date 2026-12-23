-- Run this script in Supabase Dashboard > SQL Editor.
create table if not exists public.problems (
  id uuid primary key default gen_random_uuid(),
  type text not null check (type in ('Listening','Writing')),
  part text not null,
  question text not null check (char_length(question) between 1 and 10000),
  choices text,
  answer text not null,
  explanation text,
  audio_url text,
  author text default 'ゲスト',
  created_at timestamptz not null default now()
);
alter table public.problems enable row level security;
drop policy if exists "Anyone can read problems" on public.problems;
create policy "Anyone can read problems" on public.problems for select using (true);
drop policy if exists "Anyone can post problems" on public.problems;
create policy "Anyone can post problems" on public.problems for insert with check (
  type in ('Listening','Writing')
  and char_length(question) between 1 and 10000
  and char_length(answer) between 1 and 10000
);
-- Public audio bucket. Anyone can upload and listen; use moderation/limits before large-scale launch.
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('audio','audio',true,10485760,array['audio/mpeg','audio/mp4','audio/wav','audio/ogg','audio/x-m4a'])
on conflict (id) do update set public=true;
drop policy if exists "Anyone can upload audio" on storage.objects;
create policy "Anyone can upload audio" on storage.objects for insert to anon with check (bucket_id='audio');
drop policy if exists "Anyone can read audio" on storage.objects;
create policy "Anyone can read audio" on storage.objects for select using (bucket_id='audio');