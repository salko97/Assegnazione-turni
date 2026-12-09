create table if not exists public.bookings (
  id bigint generated always as identity primary key,
  work_date date not null,
  slot text not null check (slot in ('08:00-10:00', '10:00-13:00', '13:00-16:30')),
  name text not null check (char_length(trim(name)) between 2 and 60),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  constraint bookings_one_per_member_per_slot unique (work_date, slot, owner_id)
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

create or replace function public.enforce_two_people_per_slot()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
  perform pg_advisory_xact_lock(hashtextextended(new.work_date::text || '|' || new.slot, 0));
  if (select count(*) from public.bookings where work_date = new.work_date and slot = new.slot) >= 2 then
    raise exception 'slot_full' using errcode = '23514';
  end if;
  return new;
end;
$$;

drop trigger if exists bookings_two_people_per_slot on public.bookings;
create trigger bookings_two_people_per_slot
  before insert on public.bookings
  for each row execute function public.enforce_two_people_per_slot();
