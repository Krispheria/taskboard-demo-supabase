-- TaskBoard en vivo — tabla `tareas` para el Módulo 2.
-- Córrelo en el SQL Editor de tu proyecto Supabase.
--
-- NOTA: esta tabla se crea por SQL, así que nace SIN RLS (a propósito, para que la app
-- pueda leer/escribir con la clave pública mientras todavía no enseñamos Auth).
-- En el Módulo 3 activamos RLS y políticas por usuario. NO uses esto con datos reales.

create table if not exists public.tareas (
  id          bigint generated always as identity primary key,
  titulo      text not null,
  estado      text not null default 'todo' check (estado in ('todo','doing','done')),
  completada  boolean not null default false,
  prioridad   smallint not null default 3 check (prioridad between 1 and 5),
  descripcion text,
  fecha_limite date,
  owner_id    uuid,
  creado_en   timestamptz not null default now()
);

-- Datos de ejemplo (los mismos del modo demo de la app).
insert into public.tareas (titulo, estado, prioridad) values
  ('Diseñar el esquema de la tabla tareas',        'done',  4),
  ('Conectar el MCP de Supabase a Claude Code',    'done',  5),
  ('Crear la migración de la columna prioridad',   'doing', 3),
  ('Explicar los tipos de columna en cámara',      'doing', 4),
  ('Grabar el Bloque 5 con la app en vivo',        'todo',  5),
  ('Revisar los Advisors de seguridad',            'todo',  2);

-- ──────────────────────────────────────────────────────────────────────────
-- Si en algún momento activas RLS sobre esta tabla y la app deja de leer/escribir,
-- es porque faltan políticas (RLS + 0 políticas = denegar todo). Para la DEMO del
-- Módulo 2 (sin Auth todavía) puedes abrir el acceso temporalmente así:
--
--   alter table public.tareas enable row level security;
--   create policy "demo abierta - leer"     on public.tareas for select using (true);
--   create policy "demo abierta - escribir" on public.tareas for insert with check (true);
--   create policy "demo abierta - editar"   on public.tareas for update using (true);
--   create policy "demo abierta - borrar"   on public.tareas for delete using (true);
--
-- ⚠️ "using (true)" deja la tabla abierta a cualquiera con la clave pública.
-- Es SOLO para la demo sin Auth. En el Módulo 3 lo reemplazamos por políticas reales
-- basadas en auth.uid() = owner_id.
