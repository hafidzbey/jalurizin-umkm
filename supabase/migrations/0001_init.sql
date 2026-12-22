-- 0001_init.sql — skema awal JalurIzin UMKM (integrasi Supabase + Better Auth).
--
-- Status: KODE INTEGRASI SIAP, BELUM LIVE. Tidak ada project Supabase yang
-- terhubung ke repo ini. Jalankan hanya setelah membuat project dan
-- membaca docs/SUPABASE.md.
--
-- Prinsip:
--   1. Better Auth memiliki tabel identitasnya (user, session, account,
--      verification) dari migrasinya sendiri. File ini tidak membuat
--      tabel user kedua; tabel bisnis merujuk user.id lewat owner_id.
--   2. RLS aktif default-deny di semua tabel, policy owner-only sebagai
--      pertahanan berlapis untuk akses client dengan JWT sub = user id.
--   3. Akses utama lewat server (service role melewati RLS), jadi
--      otorisasi owner WAJIB dicek di server pada setiap query.
--   4. Bucket Storage untuk file user = privat, akses signed URL dari
--      server setelah cek otorisasi.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id text primary key,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.permit_roadmaps (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  business_name text not null, business_type text, target_permit text not null, status text not null default 'in_progress',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists permit_roadmaps_owner_idx
  on public.permit_roadmaps (owner_id, created_at desc);

create table if not exists public.roadmap_steps (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  roadmap_id uuid not null references public.permit_roadmaps(id) on delete cascade, step_title text not null, source_url text, verified_on date, done boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists roadmap_steps_owner_idx
  on public.roadmap_steps (owner_id, created_at desc);

alter table public.profiles enable row level security;

create policy "profiles owner select" on public.profiles
  for select using (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner insert" on public.profiles
  for insert with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner update" on public.profiles
  for update using (id = (auth.jwt() ->> 'sub'))
  with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner delete" on public.profiles
  for delete using (id = (auth.jwt() ->> 'sub'));

alter table public.permit_roadmaps enable row level security;

create policy "permit_roadmaps owner select" on public.permit_roadmaps
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "permit_roadmaps owner insert" on public.permit_roadmaps
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "permit_roadmaps owner update" on public.permit_roadmaps
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "permit_roadmaps owner delete" on public.permit_roadmaps
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.roadmap_steps enable row level security;

create policy "roadmap_steps owner select" on public.roadmap_steps
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "roadmap_steps owner insert" on public.roadmap_steps
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "roadmap_steps owner update" on public.roadmap_steps
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "roadmap_steps owner delete" on public.roadmap_steps
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

-- Tanpa JWT ber-klaim sub yang cocok, anon key polos tidak punya akses
-- (default-deny). Tabel Better Auth jangan diekspos ke anon/authenticated;
-- aktifkan RLS tanpa policy publik di tabel-tabel itu.
