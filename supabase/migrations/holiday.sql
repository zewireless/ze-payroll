-- Add the Holiday tag column to DTR entries
alter table public.dtr_entries
  add column if not exists is_holiday boolean not null default false;

-- Make Supabase's API pick up the new column right away
notify pgrst, 'reload schema';

-- Check: should return one row showing is_holiday
select column_name, data_type, column_default
from information_schema.columns
where table_schema = 'public'
  and table_name = 'dtr_entries'
  and column_name = 'is_holiday';
