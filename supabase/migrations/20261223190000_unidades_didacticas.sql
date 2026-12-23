-- =====================================================================
-- UNIDADES DIDÁCTICAS E AVALIACIÓN POR CRITERIOS (LOMLOE) — parte 1: táboas novas
-- Camiño da nota: instrumentos (observación diaria, probas físicas, probas escritas)
--   → CRITERIOS DE AVALIACIÓN (con peso en cada UD) → UNIDADE DIDÁCTICA → TRIMESTRE → nota final
-- =====================================================================

-- CRITERIO DE AVALIACIÓN: os criterios oficiais do currículo galego de EF
-- (Decreto 156/2022 para a ESO e Decreto 157/2022 para o bacharelato). Comúns para todo o profesorado.
create table criterio_avaliacion (
  codigo     text not null,                 -- p. ex. CA3.4
  curso      text not null,                 -- 1º ESO, 2º ESO, 3º ESO, 4º ESO, 1º BAC
  obxectivo  text not null check (obxectivo in ('OBX1', 'OBX2', 'OBX3', 'OBX4', 'OBX5')),
  descricion text not null,
  primary key (codigo, curso)
);

-- UNIDADE DIDÁCTICA: a programación dun curso nun centro e ano (AVALIACIÓN 1:n UD),
-- cada UD nun trimestre (TRIMESTRE 1:n UD). Clave natural: o número da UD nesa programación.
create table unidade_didactica (
  curso_academico text not null,
  curso           text not null,
  codigo_centro   text not null,
  numero_ud       integer not null check (numero_ud > 0),
  titulo          text not null,
  sesions         integer not null check (sesions > 0),          -- sesións previstas
  trimestre       integer not null,
  peso_ud         numeric(5,2) not null check (peso_ud > 0),     -- peso na nota do trimestre
  primary key (curso_academico, curso, codigo_centro, numero_ud),
  foreign key (curso_academico, curso, codigo_centro) references avaliacion (curso_academico, curso, codigo_centro),
  foreign key (curso_academico, trimestre) references trimestre (curso_academico, numero)
);

-- AVALÍASE CON (UD n:m CRITERIO): como na programación oficial: peso, mínimo de consecución e instrumento
create table avaliase_con (
  curso_academico    text not null,
  curso              text not null,
  codigo_centro      text not null,
  numero_ud          integer not null,
  codigo_criterio    text not null,
  peso               numeric(5,2) not null check (peso > 0),
  minimo_consecucion text not null,
  instrumento        text not null check (instrumento in ('Observación diaria', 'Proba física', 'Proba escrita')),
  primary key (curso_academico, curso, codigo_centro, numero_ud, codigo_criterio),
  foreign key (curso_academico, curso, codigo_centro, numero_ud) references unidade_didactica on delete cascade,
  foreign key (codigo_criterio, curso) references criterio_avaliacion (codigo, curso)
);

-- ADAPTACIÓN (ALUMNOS n:m UD): só o alumnado que precisa outras porcentaxes nunha UD (rexístranse só as excepcións)
create table adaptacion (
  dni_expediente        text not null references alumnos (dni_expediente),
  curso_academico       text not null,
  curso                 text not null,
  codigo_centro         text not null,
  numero_ud             integer not null,
  porcentaxe_diaria     numeric(5,2) not null check (porcentaxe_diaria >= 0),
  porcentaxe_fisicas    numeric(5,2) not null check (porcentaxe_fisicas >= 0),
  porcentaxe_escritas   numeric(5,2) not null check (porcentaxe_escritas >= 0),
  check (porcentaxe_diaria + porcentaxe_fisicas + porcentaxe_escritas = 100),
  primary key (dni_expediente, curso_academico, curso, codigo_centro, numero_ud),
  foreign key (curso_academico, curso, codigo_centro, numero_ud) references unidade_didactica on delete cascade
);

-- OBTEÑEN (ALUMNOS n:m TRIMESTRE): a nota do trimestre gárdase cando o profe pecha a avaliación
create table nota_trimestre (
  dni_expediente  text not null references alumnos (dni_expediente),
  curso_academico text not null,
  numero          integer not null,
  nota            numeric(4,2) not null check (nota between 0 and 10),
  data_peche      date not null,
  primary key (dni_expediente, curso_academico, numero),
  foreign key (curso_academico, numero) references trimestre (curso_academico, numero)
);

-- REMATAN CON (ALUMNOS n:m AVALIACIÓN): a nota final do curso, gardada ao pechar o 3º trimestre
create table nota_final (
  dni_expediente  text not null references alumnos (dni_expediente),
  curso_academico text not null,
  curso           text not null,
  codigo_centro   text not null,
  nota            numeric(4,2) not null check (nota between 0 and 10),
  data_peche      date not null,
  primary key (dni_expediente, curso_academico, curso, codigo_centro),
  foreign key (curso_academico, curso, codigo_centro) references avaliacion (curso_academico, curso, codigo_centro)
);

-- Cada sesión pertence a unha UD (UD 1:n CLASES DIARIAS) e cada proba aplícase nunha UD (PERTENCEN A: PROBAS n:m UD).
-- Engádense baleiras; os datos énchense e na parte 2 pasan a ser obrigatorias.
alter table clases_diarias add column curso_academico text, add column curso text, add column numero_ud integer;
alter table pertencen_a drop constraint pertencen_a_pkey;   -- a clave nova (coa UD) ponse na parte 2
alter table pertencen_a drop column trimestre;            -- o trimestre xa o indica a UD
alter table pertencen_a add column numero_ud integer;

-- Seguridade: os criterios son comúns; as UD e os seus criterios, do centro; adaptacións e notas, do meu alumnado
alter table criterio_avaliacion enable row level security;
alter table unidade_didactica   enable row level security;
alter table avaliase_con        enable row level security;
alter table adaptacion          enable row level security;
alter table nota_trimestre      enable row level security;
alter table nota_final          enable row level security;
create policy "criterios_comuns" on criterio_avaliacion for all to authenticated using (true) with check (true);
create policy "ud_do_meu_centro" on unidade_didactica for all to authenticated
  using (codigo_centro = public.meu_centro()) with check (codigo_centro = public.meu_centro());
create policy "criterios_das_ud_do_meu_centro" on avaliase_con for all to authenticated
  using (codigo_centro = public.meu_centro()) with check (codigo_centro = public.meu_centro());
create policy "adaptacions_do_meu_alumnado" on adaptacion for all to authenticated
  using (public.e_meu_alumno(dni_expediente)) with check (public.e_meu_alumno(dni_expediente));
create policy "notas_do_meu_alumnado" on nota_trimestre for all to authenticated
  using (public.e_meu_alumno(dni_expediente)) with check (public.e_meu_alumno(dni_expediente));
create policy "notas_finais_do_meu_alumnado" on nota_final for all to authenticated
  using (public.e_meu_alumno(dni_expediente)) with check (public.e_meu_alumno(dni_expediente));
