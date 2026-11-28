-- In Supabase: SQL Editor -> New query -> alles einfügen -> Run
create table if not exists public.wochenplan (
  id text primary key,
  data jsonb not null default '{"weeks":{}}',
  updated_at timestamptz not null default now()
);
alter table public.wochenplan enable row level security;

-- Alle (auch das Handy ohne Anmeldung) dürfen LESEN:
create policy "alle lesen" on public.wochenplan for select to anon, authenticated using (true);
-- Nur der angemeldete Benutzer (du am PC) darf SCHREIBEN:
create policy "nur angemeldet aendern" on public.wochenplan for update to authenticated using (true) with check (true);
create policy "nur angemeldet anlegen" on public.wochenplan for insert to authenticated with check (true);

insert into public.wochenplan (id, data) values ('plan', '{"weeks":{}}') on conflict (id) do nothing;
