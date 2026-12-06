-- =====================================================================
-- FALTAN A e atributo Práctica en ASISTEN A
-- · ASISTEN A: quen está na clase. «Práctica» di se practica normal, lesionado/a ou exento/a
--   (o alumnado lesionado está na clase e avalíase a súa actitude).
-- · FALTAN A (ALUMNOS n:m CLASES DIARIAS, opcional nos dous lados): só as faltas,
--   con «Tipo de falta» (Xustificada / Sen xustificar). Así ASISTEN A nunca ten ítems baleiros.
-- =====================================================================
alter table asisten_a add column practica text not null default 'Normal'
  check (practica in ('Normal', 'Lesionado/a', 'Exento/a'));

create table faltan_a (
  dni_expediente text not null references alumnos (dni_expediente),
  data_hora      timestamp not null,
  grupo          text not null,
  codigo_centro  text not null,
  tipo_de_falta  text not null check (tipo_de_falta in ('Xustificada', 'Sen xustificar')),
  primary key (dni_expediente, data_hora, grupo, codigo_centro),
  foreign key (data_hora, grupo, codigo_centro) references clases_diarias (data_hora, grupo, codigo_centro)
);
alter table faltan_a enable row level security;
-- Igual ca ASISTEN A: cada profe só ve e garda as faltas do seu alumnado
create policy "faltas_do_meu_alumnado" on faltan_a for all to authenticated
  using (public.e_meu_alumno(dni_expediente)) with check (public.e_meu_alumno(dni_expediente));
