-- Parque Caldas 2026 · Paso 1: tabla, permisos y tiempo real
-- Pega todo esto en Supabase → SQL Editor → New query → Run.

create table if not exists public.plaza (
  id         text primary key,
  kind       text not null default 'friend',   -- 'friend' o 'settings'
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- Cambia solo los campos que llegan (posición, deseos, pólvora…)
create or replace function public.plaza_patch(p_id text, p_patch jsonb)
returns void language sql as $$
  update public.plaza set data = data || p_patch, updated_at = now() where id = p_id;
$$;
grant execute on function public.plaza_patch(text, jsonb) to anon, authenticated;

-- Acceso abierto: cualquiera con el enlace de la página puede jugar.
alter table public.plaza enable row level security;
drop policy if exists plaza_leer   on public.plaza;
drop policy if exists plaza_crear  on public.plaza;
drop policy if exists plaza_editar on public.plaza;
drop policy if exists plaza_borrar on public.plaza;
create policy plaza_leer   on public.plaza for select to anon, authenticated using (true);
create policy plaza_crear  on public.plaza for insert to anon, authenticated with check (true);
create policy plaza_editar on public.plaza for update to anon, authenticated using (true) with check (true);
create policy plaza_borrar on public.plaza for delete to anon, authenticated using (true);
grant select, insert, update, delete on public.plaza to anon, authenticated;

-- Tiempo real: los demás ven cada movimiento al instante
do $$ begin
  alter publication supabase_realtime add table public.plaza;
exception when duplicate_object then null; end $$;
