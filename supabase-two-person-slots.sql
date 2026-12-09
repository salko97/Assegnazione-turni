-- Replace the former one-person-per-slot rule with one booking per person
-- and a transaction-safe maximum of two people per slot.
alter table public.bookings
  drop constraint if exists bookings_one_per_slot;

alter table public.bookings
  drop constraint if exists bookings_one_per_member_per_slot;

alter table public.bookings
  add constraint bookings_one_per_member_per_slot unique (work_date, slot, owner_id);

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
