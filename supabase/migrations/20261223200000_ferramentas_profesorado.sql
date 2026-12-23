-- =====================================================================
-- FASE 3 · FERRAMENTAS PARA O PROFESORADO
--  · HORARIO (Curso académico, Grupo, Código centro, Día da semana, Hora inicio, Lugar)
--      ESTABLECE: CENTRO EDUCATIVO 1 — N HORARIO → coa programación automática das sesións
--  · DÍAS NON LECTIVOS (Código centro, Data inicio, Data fin, Motivo)
--      MARCA: CENTRO EDUCATIVO 1 — N DÍAS NON LECTIVOS → a programación salta festivos e vacacións
--  · RECUPERAN: ALUMNOS n — m UNIDADE DIDÁCTICA (Data, Actividade, Nota). Só quen recupera.
--  · INDICADOR (Nome proba, Número indicador, Descrición, Peso)
--      VALÓRASE CON: PROBAS 1 — N INDICADOR → rúbrica das probas prácticas
--  · ACADAN: ALUMNOS n — m INDICADOR (Data, Nivel 1-4). A nota da proba gárdase en REALIZAN.
--  · INCIDENCIA (ID incidencia, Tipo, Descrición) — OCORRE EN: CLASES DIARIAS 1 — N INCIDENCIA
--  · IMPLICAN: INCIDENCIA n — m ALUMNOS (só cando hai alumnado implicado: ningunha columna baleira)
--  · Sesións: borrar ou cambiar a data dunha sesión leva consigo asistencia, faltas e IMPARTE.
--  · Seguridade: o profesorado de prácticas/apoio xa non se une só a un grupo, engádeo o titular,
--    e ninguén pode ligarse (REXISTRA) a alumnado que xa ten outro profe.
-- =====================================================================

-- ---------- HORARIO e DÍAS NON LECTIVOS ----------
create table horario (
  curso_academico  text not null,
  grupo            text not null,
  codigo_centro    text not null references centro_educativo (codigo_centro),
  dia_semana       smallint not null check (dia_semana between 1 and 5),   -- 1 = luns … 5 = venres
  hora_inicio      time not null,
  lugar            text not null,
  primary key (curso_academico, grupo, codigo_centro, dia_semana, hora_inicio)
);

create table dias_non_lectivos (
  codigo_centro  text not null references centro_educativo (codigo_centro),
  data_inicio    date not null,
  data_fin       date not null,
  motivo         text not null,
  primary key (codigo_centro, data_inicio),
  check (data_fin >= data_inicio)
);

-- ---------- RECUPERACIÓNS ----------
create table recuperan (
  dni_expediente   text not null references alumnos (dni_expediente),
  curso_academico  text not null,
  curso            text not null,
  codigo_centro    text not null,
  numero_ud        integer not null,
  data             date not null,
  actividade       text not null,
  nota             numeric(4,2) not null check (nota between 0 and 10),
  primary key (dni_expediente, curso_academico, curso, codigo_centro, numero_ud),
  foreign key (curso_academico, curso, codigo_centro, numero_ud) references unidade_didactica on delete cascade
);

-- ---------- RÚBRICAS ----------
create table indicador (
  nome_proba        text not null references probas (nome_proba) on delete cascade,
  numero_indicador  smallint not null check (numero_indicador >= 1),
  descricion        text not null,
  peso              numeric(5,2) not null check (peso > 0),
  primary key (nome_proba, numero_indicador)
);

create table acadan (
  dni_expediente    text not null references alumnos (dni_expediente),
  nome_proba        text not null,
  numero_indicador  smallint not null,
  data              date not null,
  nivel             smallint not null check (nivel between 1 and 4),  -- 1 non conseguido · 2 en proceso · 3 conseguido · 4 excelente
  primary key (dni_expediente, nome_proba, numero_indicador, data),
  foreign key (nome_proba, numero_indicador) references indicador on delete cascade
);

-- ---------- INCIDENCIAS ----------
create table incidencia (
  id_incidencia  bigint generated always as identity primary key,
  data_hora      timestamp not null,
  grupo          text not null,
  codigo_centro  text not null,
  tipo           text not null check (tipo in ('Conflito', 'Accidente', 'Material', 'Outra')),
  descricion     text not null,
  foreign key (data_hora, grupo, codigo_centro) references clases_diarias on delete cascade on update cascade
);

create table implican (
  id_incidencia   bigint not null references incidencia on delete cascade,
  dni_expediente  text not null references alumnos (dni_expediente),
  primary key (id_incidencia, dni_expediente)
);

-- ---------- SESIÓNS: borrar ou mover unha sesión leva consigo o que depende dela ----------
alter table imparte drop constraint imparte_data_hora_grupo_codigo_centro_fkey,
  add foreign key (data_hora, grupo, codigo_centro) references clases_diarias on delete cascade on update cascade;
alter table asisten_a drop constraint asisten_a_data_hora_grupo_codigo_centro_fkey,
  add foreign key (data_hora, grupo, codigo_centro) references clases_diarias on delete cascade on update cascade;
alter table faltan_a drop constraint faltan_a_data_hora_grupo_codigo_centro_fkey,
  add foreign key (data_hora, grupo, codigo_centro) references clases_diarias on delete cascade on update cascade;

-- ---------- REGRAS DE ACCESO das táboas novas ----------
alter table horario enable row level security;
alter table dias_non_lectivos enable row level security;
alter table recuperan enable row level security;
alter table indicador enable row level security;
alter table acadan enable row level security;
alter table incidencia enable row level security;
alter table implican enable row level security;

-- Horario e incidencias: dos grupos que teño no meu centro (igual ca CLASES DIARIAS)
create policy "horario_dos_meus_grupos" on horario for all to authenticated
  using (codigo_centro = public.meu_centro()
         and exists (select 1 from rexistra r where r.dni_profe = public.meu_dni() and r.grupo = horario.grupo and r.curso_academico = horario.curso_academico))
  with check (codigo_centro = public.meu_centro()
         and exists (select 1 from rexistra r where r.dni_profe = public.meu_dni() and r.grupo = horario.grupo and r.curso_academico = horario.curso_academico));
create policy "incidencias_dos_meus_grupos" on incidencia for all to authenticated
  using (codigo_centro = public.meu_centro()
         and exists (select 1 from rexistra r where r.dni_profe = public.meu_dni() and r.grupo = incidencia.grupo))
  with check (codigo_centro = public.meu_centro()
         and exists (select 1 from rexistra r where r.dni_profe = public.meu_dni() and r.grupo = incidencia.grupo));
-- Calendario: do meu centro
create policy "calendario_do_meu_centro" on dias_non_lectivos for all to authenticated
  using (codigo_centro = public.meu_centro()) with check (codigo_centro = public.meu_centro());
-- Rúbricas: catálogo común do departamento, como PROBAS e BAREMO
create policy "indicadores_comuns" on indicador for all to authenticated using (true) with check (true);
-- Datos de cada alumno/a: só o seu profesorado
create policy "recuperacions_do_meu_alumnado" on recuperan for all to authenticated
  using (public.e_meu_alumno(dni_expediente)) with check (public.e_meu_alumno(dni_expediente));
create policy "rubricas_do_meu_alumnado" on acadan for all to authenticated
  using (public.e_meu_alumno(dni_expediente)) with check (public.e_meu_alumno(dni_expediente));
create policy "implicados_do_meu_alumnado" on implican for all to authenticated
  using (public.e_meu_alumno(dni_expediente)) with check (public.e_meu_alumno(dni_expediente));

-- ---------- SEGURIDADE: quen pode ver a que alumnado ----------
-- Podo ligarme (REXISTRA) a un alumno se é novo (ninguén o ten) ou se xa é meu.
-- O alumnado doutro profe só se comparte se el me engade ao grupo (engadir_profe_ao_grupo).
create function public.podo_rexistrar(dni_alumno text) returns boolean
language sql stable security definer set search_path = public
as $$
  select not exists (select 1 from rexistra where dni_expediente = dni_alumno)
      or exists (select 1 from rexistra where dni_expediente = dni_alumno and dni_profe = public.meu_dni())
$$;
drop policy "os_meus_rexistros" on rexistra;
create policy "ver_os_meus_rexistros" on rexistra for select to authenticated using (dni_profe = public.meu_dni());
create policy "borrar_os_meus_rexistros" on rexistra for delete to authenticated using (dni_profe = public.meu_dni());
create policy "cambiar_os_meus_rexistros" on rexistra for update to authenticated
  using (dni_profe = public.meu_dni()) with check (dni_profe = public.meu_dni());
create policy "rexistrar_alumnado" on rexistra for insert to authenticated
  with check (dni_profe = public.meu_dni() and public.podo_rexistrar(dni_expediente));

-- O titular engade ao profe de prácticas/apoio co seu correo: lígao ao alumnado e ás sesións do grupo
create function public.engadir_profe_ao_grupo(p_correo text, p_grupo text, p_curso text, p_funcion text)
returns integer
language plpgsql security definer set search_path = public
as $$
declare
  eu text := public.meu_dni();
  centro_meu text := public.meu_centro();
  outro text;
  n integer;
begin
  if eu is null then raise exception 'primeiro completa os teus datos de profesor/a'; end if;
  if p_funcion not in ('Titular', 'Substituto', 'Apoio', 'Prácticas') then raise exception 'función non válida'; end if;
  if not exists (select 1 from rexistra where dni_profe = eu and grupo = p_grupo and curso_academico = p_curso) then
    raise exception 'só podes engadir profesorado aos teus grupos';
  end if;
  select dni into outro from profesor where lower(correo) = lower(trim(p_correo)) and codigo_centro = centro_meu;
  if outro is null then
    raise exception 'non hai ningún profe do teu centro con ese correo: primeiro ten que entrar na app e completar os seus datos';
  end if;
  if outro = eu then raise exception 'ese correo é o teu'; end if;
  insert into rexistra (dni_profe, dni_expediente, curso_academico, grupo)
    select outro, dni_expediente, curso_academico, grupo from rexistra
    where dni_profe = eu and grupo = p_grupo and curso_academico = p_curso
  on conflict do nothing;
  get diagnostics n = row_count;
  insert into imparte (dni_profe, data_hora, grupo, codigo_centro, funcion)
    select outro, data_hora, grupo, codigo_centro, p_funcion from clases_diarias
    where codigo_centro = centro_meu and grupo = p_grupo
  on conflict do nothing;
  return n;
end
$$;

-- Profesorado dun grupo meu (para ver quen máis o ten)
create function public.profes_do_grupo(p_grupo text, p_curso text)
returns table (dni text, nome text, correo text)
language sql stable security definer set search_path = public
as $$
  select distinct p.dni, p.nome, p.correo
  from rexistra r join profesor p on p.dni = r.dni_profe
  where r.grupo = p_grupo and r.curso_academico = p_curso and p.codigo_centro = public.meu_centro()
    and exists (select 1 from rexistra m where m.dni_profe = public.meu_dni() and m.grupo = p_grupo and m.curso_academico = p_curso)
  order by p.nome
$$;

-- Quitar dun grupo meu a un profe de prácticas/apoio (nunca a quen é titular dese grupo)
create function public.quitar_profe_do_grupo(p_dni text, p_grupo text, p_curso text)
returns integer
language plpgsql security definer set search_path = public
as $$
declare n integer;
begin
  if not exists (select 1 from rexistra where dni_profe = public.meu_dni() and grupo = p_grupo and curso_academico = p_curso) then
    raise exception 'só podes cambiar o profesorado dos teus grupos';
  end if;
  if exists (select 1 from imparte where dni_profe = p_dni and grupo = p_grupo and funcion = 'Titular') then
    raise exception 'non se pode quitar a quen é titular do grupo';
  end if;
  delete from rexistra where dni_profe = p_dni and grupo = p_grupo and curso_academico = p_curso;
  get diagnostics n = row_count;
  return n;
end
$$;

-- Xa non se usan: cada un podía unirse só a un grupo do centro
drop function public.unirme_ao_grupo(text, text, text);
drop function public.grupos_do_meu_centro(text);

revoke execute on function public.podo_rexistrar(text) from public, anon;
revoke execute on function public.engadir_profe_ao_grupo(text, text, text, text) from public, anon;
revoke execute on function public.profes_do_grupo(text, text) from public, anon;
revoke execute on function public.quitar_profe_do_grupo(text, text, text) from public, anon;
grant execute on function public.podo_rexistrar(text) to authenticated;
grant execute on function public.engadir_profe_ao_grupo(text, text, text, text) to authenticated;
grant execute on function public.profes_do_grupo(text, text) to authenticated;
grant execute on function public.quitar_profe_do_grupo(text, text, text) to authenticated;
