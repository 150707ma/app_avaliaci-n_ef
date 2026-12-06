-- Datos de exemplo para FALTAN A (despois da migración 20261207001000):
-- as ausencias das clases pasadas de Xoán pasan a FALTAN A (≈6 de cada 10 xustificadas)
-- e un 3 % das asistencias quedan como «Lesionado/a».
begin;
select setseed(0.77);
insert into faltan_a (dni_expediente, data_hora, grupo, codigo_centro, tipo_de_falta)
select r.dni_expediente, c.data_hora, c.grupo, c.codigo_centro,
       case when random() < 0.6 then 'Xustificada' else 'Sen xustificar' end
from clases_diarias c
join rexistra r on r.grupo = c.grupo and r.dni_profe = '00000000T' and r.curso_academico = '2026-27'
where c.codigo_centro = '99999999' and c.data_hora < '2026-12-07'
  and exists (select 1 from asisten_a x where x.grupo = c.grupo and x.data_hora = c.data_hora and x.codigo_centro = c.codigo_centro)
  and not exists (select 1 from asisten_a x where x.dni_expediente = r.dni_expediente and x.grupo = c.grupo and x.data_hora = c.data_hora and x.codigo_centro = c.codigo_centro)
on conflict do nothing;
update asisten_a set practica = 'Lesionado/a' where random() < 0.03;
commit;
