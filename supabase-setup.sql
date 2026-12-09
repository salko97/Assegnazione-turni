create table if not exists public.bookings (
  id bigint generated always as identity primary key,
  work_date date not null,
  slot text not null check (slot in ('08:00-10:00', '10:00-13:00', '13:00-16:30')),
  name text not null check (char_length(trim(name)) between 2 and 60),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  constraint bookings_one_per_slot unique (work_date, slot)
);

alter table public.bookings enable row level security;
grant select, insert, delete on public.bookings to anon, authenticated;
grant usage, select on sequence public.bookings_id_seq to anon, authenticated;

create policy "Anyone can view bookings" on public.bookings
  for select to anon, authenticated using (true);
create policy "Users can book as themselves" on public.bookings
  for insert to authenticated with check (owner_id = auth.uid());
create policy "Users can cancel their own bookings" on public.bookings
  for delete to authenticated using (owner_id = auth.uid());
