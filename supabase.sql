-- Futbolas: táboa do reto do día (prefixo futbolas_)
-- Pégao en Supabase → SQL Editor → New query → Run.

create table if not exists public.futbolas_reto (
  id bigint generated always as identity primary key,
  dia date not null,
  nome text not null check (char_length(nome) between 1 and 16),
  puntos int not null check (puntos between 0 and 300),
  gf int not null check (gf between 0 and 80),
  gc int not null check (gc between 0 and 80),
  modelo text check (modelo in ('delgado','presas','tsunami','pesxuntos')),
  dispositivo text not null check (char_length(dispositivo) between 3 and 40),
  creado timestamptz not null default now()
);

create index if not exists futbolas_reto_dia_idx on public.futbolas_reto (dia, puntos desc);

alter table public.futbolas_reto enable row level security;

-- calquera pode ler a clasificación
drop policy if exists "futbolas_reto ler" on public.futbolas_reto;
create policy "futbolas_reto ler" on public.futbolas_reto
  for select to anon, authenticated using (true);

-- calquera pode engadir unha partida, pero só do día de hoxe (hora de España), con marxe dun día
drop policy if exists "futbolas_reto engadir" on public.futbolas_reto;
create policy "futbolas_reto engadir" on public.futbolas_reto
  for insert to anon, authenticated
  with check (dia between (now() at time zone 'Europe/Madrid')::date - 1
                      and (now() at time zone 'Europe/Madrid')::date + 1);

grant select, insert on public.futbolas_reto to anon, authenticated;
