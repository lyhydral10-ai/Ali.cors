-- شغّل هذا الكود مرة واحدة داخل Supabase -> SQL Editor لتفعيل المزامنة الفورية بين المدير والطلاب
create table if not exists public.ah_app_state (
  id text primary key,
  payload jsonb not null,
  updated_at timestamptz default now()
);

alter table public.ah_app_state enable row level security;

create policy "Allow public read/write for AH course app"
on public.ah_app_state
for all
using (true)
with check (true);
