-- =====================================================================
-- Modelo E-C da app de avaliación de EF (diapositiva 4) pasado a táboas
-- 8 entidades + 7 correspondencias n:m = 15 táboas
-- As correspondencias 1:n (MÍDESE EN, PUNTÚASE CON) non crean táboa:
-- a súa clave pasa como clave foránea (PROBAS.medida, BAREMO.nome_proba).
-- Todas as columnas levan NOT NULL: ningunha táboa pode ter valores baleiros.
-- =====================================================================

-- ---------- ENTIDADES ----------

create table tipo_de_resultado (
  medida            text primary key,
  unidade           text not null,
  mellor_resultado  text not null
);

create table probas (
  nome_proba           text primary key,
  tipo                 text not null,
  intentos_permitidos  smallint not null check (intentos_permitidos >= 1),
  marca_que_conta      text not null,
  medida               text not null references tipo_de_resultado (medida)
);

create table baremo (
  nome_proba       text not null references probas (nome_proba),
  idade            smallint not null,
  sexo             text not null,
  nota             numeric(4,2) not null check (nota between 0 and 10),
  marca_necesaria  numeric not null,
  primary key (nome_proba, idade, sexo, nota)
);

create table alumnos (
  dni_expediente     text primary key,
  nome_apelidos      text not null,
  data_nacemento     date not null,
  correo             text not null,
  telefono           text not null,
  enderezo           text not null,
  sexo               text not null
);

create table profesor (
  dni             text primary key,
  nome            text not null,
  correo          text not null,
  data_nacemento  date not null,
  telefono        text not null
);

create table clases_diarias (
  data_hora  timestamp not null,
  grupo      text not null,
  obxectivo  text not null,
  lugar      text not null,
  primary key (data_hora, grupo)
);

create table trimestre (
  curso_academico  text not null,
  numero           smallint not null check (numero between 1 and 3),
  data_inicio      date not null,
  data_fin         date not null check (data_fin > data_inicio),
  primary key (curso_academico, numero)
);

create table avaliacion (
  curso_academico        text not null,
  curso                  text not null,
  data_avaliacion_final  date not null,
  primary key (curso_academico, curso)
);

-- ---------- CORRESPONDENCIAS n:m ----------

-- PROBAS n — REALIZAN — m ALUMNOS (cada intento é unha fila)
create table realizan (
  dni_expediente  text not null references alumnos (dni_expediente),
  nome_proba      text not null references probas (nome_proba),
  data            date not null,
  n_intento       smallint not null check (n_intento >= 1),
  marca           numeric not null,
  primary key (dni_expediente, nome_proba, data, n_intento)
);

-- PROFESOR n — REXISTRA — m ALUMNOS
create table rexistra (
  dni_profe        text not null references profesor (dni),
  dni_expediente   text not null references alumnos (dni_expediente),
  curso_academico  text not null,
  grupo            text not null,
  primary key (curso_academico, dni_profe, dni_expediente)
);

-- PROFESOR m — IMPARTE — n CLASES DIARIAS
create table imparte (
  dni_profe  text not null references profesor (dni),
  data_hora  timestamp not null,
  grupo      text not null,
  funcion    text not null check (funcion in ('Titular', 'Substituto', 'Apoio', 'Prácticas')),
  primary key (dni_profe, data_hora, grupo),
  foreign key (data_hora, grupo) references clases_diarias (data_hora, grupo)
);

-- ALUMNOS n — ASISTEN A — m CLASES DIARIAS
-- 👍/👎 gárdase como 1/0; ✅/🟡/❌ gárdase como 2/1/0
create table asisten_a (
  dni_expediente                      text not null references alumnos (dni_expediente),
  data_hora                           timestamp not null,
  grupo                               text not null,
  puntualidade                        smallint not null check (puntualidade in (0, 1)),
  roupa_axeitada_hixiene              smallint not null check (roupa_axeitada_hixiene in (0, 1, 2)),
  participacion_esforzo               smallint not null check (participacion_esforzo in (0, 1, 2)),
  companeirismo_xogo_limpo            smallint not null check (companeirismo_xogo_limpo in (0, 1, 2)),
  coidado_material_instalacions       smallint not null check (coidado_material_instalacions in (0, 1)),
  respecto                            smallint not null check (respecto in (0, 1)),
  atencion_cumprimento_explicacions   smallint not null check (atencion_cumprimento_explicacions in (0, 1, 2)),
  primary key (dni_expediente, data_hora, grupo),
  foreign key (data_hora, grupo) references clases_diarias (data_hora, grupo)
);

-- ALUMNOS m — AVALÍANSE — n TRIMESTRE
create table avalianse (
  dni_expediente                 text not null references alumnos (dni_expediente),
  curso_academico                text not null,
  numero                         smallint not null,
  porcentaxe_probas_fisicas      numeric(5,2) not null check (porcentaxe_probas_fisicas between 0 and 100),
  porcentaxe_probas_escritas     numeric(5,2) not null check (porcentaxe_probas_escritas between 0 and 100),
  porcentaxe_avaliacion_diaria   numeric(5,2) not null check (porcentaxe_avaliacion_diaria between 0 and 100),
  primary key (dni_expediente, curso_academico, numero),
  foreign key (curso_academico, numero) references trimestre (curso_academico, numero),
  check (porcentaxe_probas_fisicas + porcentaxe_probas_escritas + porcentaxe_avaliacion_diaria = 100)
);

-- PROBAS n — PERTENCEN A — m AVALIACIÓN
create table pertencen_a (
  nome_proba       text not null references probas (nome_proba),
  curso_academico  text not null,
  curso            text not null,
  trimestre        smallint not null check (trimestre between 1 and 3),
  peso_probas      numeric(5,2) not null check (peso_probas > 0),
  primary key (nome_proba, curso_academico, curso, trimestre),
  foreign key (curso_academico, curso) references avaliacion (curso_academico, curso)
);

-- AVALIACIÓN m — CONTÉN — n TRIMESTRE
create table conten (
  curso_academico  text not null,
  numero           smallint not null,
  curso            text not null,
  peso_trimestre   numeric(5,2) not null check (peso_trimestre > 0),
  primary key (curso_academico, numero, curso),
  foreign key (curso_academico, numero) references trimestre (curso_academico, numero),
  foreign key (curso_academico, curso) references avaliacion (curso_academico, curso)
);

-- ---------- SEGURIDADE ----------
-- Son datos de alumnado menor de idade: ninguén os pode ler nin escribir
-- desde fóra ata que creemos o acceso do profesorado (inicio de sesión).
alter table tipo_de_resultado enable row level security;
alter table probas            enable row level security;
alter table baremo            enable row level security;
alter table alumnos           enable row level security;
alter table profesor          enable row level security;
alter table clases_diarias    enable row level security;
alter table trimestre         enable row level security;
alter table avaliacion        enable row level security;
alter table realizan          enable row level security;
alter table rexistra          enable row level security;
alter table imparte           enable row level security;
alter table asisten_a         enable row level security;
alter table avalianse         enable row level security;
alter table pertencen_a       enable row level security;
alter table conten            enable row level security;
