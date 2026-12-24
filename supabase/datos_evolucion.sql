-- =====================================================================
-- Datos de exemplo: AVALIACIÓN INICIAL de setembro na Course Navette (profe Xoán, Centro de exemplo)
-- Para poder ver a evolución nas probas físicas (setembro → novembro). A LOMLOE pide unha avaliación
-- inicial ao comezo do curso. Cada alumno/a con marca en novembro recibe unha marca de setembro:
-- a maioría un pouco peor (melloran co traballo do trimestre) e un 12 % algo mellor (empeoran).
-- Data: a primeira sesión do seu grupo desde o 14/09/2026.
-- =====================================================================
begin;
select setseed(0.47);
with primeira as (
  select grupo, min(data_hora)::date data from clases_diarias
  where codigo_centro = '99999999' and data_hora >= '2026-09-14' group by grupo
), novembro as (
  select r.dni_expediente, x.grupo, max(r.marca) marca
  from realizan r join rexistra x on x.dni_expediente = r.dni_expediente and x.dni_profe = '00000000T' and x.curso_academico = '2026-27'
  where r.nome_proba = 'Course Navette' and r.data between '2026-10-01' and '2026-11-30'
  group by 1, 2
)
insert into realizan (dni_expediente, nome_proba, data, n_intento, marca)
select n.dni_expediente, 'Course Navette', p.data, 1,
       greatest(1, round((case when random() < 0.12 then n.marca + 0.5 + random() * 0.5 else n.marca - 0.5 - random() * 2 end) * 2) / 2)
from novembro n join primeira p on p.grupo = n.grupo
on conflict do nothing;
commit;
select count(*) marcas_setembro, min(data), max(data) from realizan where nome_proba = 'Course Navette' and data < '2026-10-01';
