create extension if not exists pgcrypto;
create table if not exists public.trips (
  id uuid primary key default gen_random_uuid(),
  name text not null default '上海旅行',
  start_date date,
  end_date date,
  invite_code text unique not null default encode(gen_random_bytes(6), 'hex'),
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now()
);
create table if not exists public.places (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid not null references public.trips(id) on delete cascade,
  name text not null,
  address text,
  area text,
  tag text not null default '备选',
  day integer not null default 1 check (day between 1 and 3),
  reason text,
  image_url text,
  latitude double precision,
  longitude double precision,
  visited boolean not null default false,
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now()
);
create table if not exists public.album_photos (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid not null references public.trips(id) on delete cascade,
  storage_path text not null,
  caption text,
  uploaded_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now()
);
alter table public.trips enable row level security;
alter table public.places enable row level security;
alter table public.album_photos enable row level security;
create policy "trip members can read trips" on public.trips for select to authenticated using (created_by = auth.uid() or true);
create policy "authenticated can create trips" on public.trips for insert to authenticated with check (created_by = auth.uid());
create policy "trip places readable" on public.places for select to authenticated using (true);
create policy "trip places writable" on public.places for all to authenticated using (true) with check (true);
create policy "trip album readable" on public.album_photos for select to authenticated using (true);
create policy "trip album writable" on public.album_photos for all to authenticated using (true) with check (true);
insert into storage.buckets (id,name,public) values ('trip-photos','trip-photos',true) on conflict (id) do nothing;
create policy "public read trip photos" on storage.objects for select using (bucket_id = 'trip-photos');
create policy "authenticated upload trip photos" on storage.objects for insert to authenticated with check (bucket_id = 'trip-photos');
