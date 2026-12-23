-- =====================================================================
-- Datos de exemplo das ferramentas da fase 3 (profe Xoán Pereira, Centro de exemplo 99999999)
--  · HORARIO de cada grupo: sacado das sesións que xa ten programadas (día e hora que se repiten)
--  · DÍAS NON LECTIVOS: calendario escolar de Galicia 2026-27 (Orde do 4 de xuño de 2026) e festa local de Lugo
--  · Rúbrica da "Práctica · Voleibol" (4 indicadores) e niveis do alumnado que xa a fixo
--  · Tres incidencias de exemplo
-- =====================================================================
begin;
select setseed(0.31);

-- HORARIO: cada día e hora que se repite polo menos 5 veces, co lugar máis habitual
insert into horario (curso_academico, grupo, codigo_centro, dia_semana, hora_inicio, lugar)
select distinct on (grupo, dia, hora) '2026-27', grupo, codigo_centro, dia, hora, lugar
from (select grupo, codigo_centro, extract(isodow from data_hora)::int dia, data_hora::time hora, lugar, count(*) n,
             sum(count(*)) over (partition by grupo, codigo_centro, extract(isodow from data_hora)::int, data_hora::time) total
      from clases_diarias where codigo_centro = '99999999' and extract(isodow from data_hora) between 1 and 5
      group by grupo, codigo_centro, extract(isodow from data_hora)::int, data_hora::time, lugar) x
where total >= 5
order by grupo, dia, hora, n desc
on conflict do nothing;

-- DÍAS NON LECTIVOS 2026-27
insert into dias_non_lectivos (codigo_centro, data_inicio, data_fin, motivo) values
('99999999', '2026-10-05', '2026-10-05', 'Festa local: San Froilán (Lugo)'),
('99999999', '2026-10-12', '2026-10-12', 'Festa Nacional de España'),
('99999999', '2026-12-07', '2026-12-08', 'Día do Ensino e Inmaculada Concepción'),
('99999999', '2026-12-22', '2027-01-07', 'Vacacións de Nadal'),
('99999999', '2027-02-08', '2027-02-10', 'Vacacións de Entroido'),
('99999999', '2027-03-19', '2027-03-19', 'San Xosé'),
('99999999', '2027-03-22', '2027-03-29', 'Vacacións de Semana Santa'),
('99999999', '2027-05-17', '2027-05-17', 'Día das Letras Galegas')
on conflict do nothing;

-- RÚBRICA da práctica de voleibol
insert into indicador (nome_proba, numero_indicador, descricion, peso) values
('Práctica · Voleibol', 1, 'Toque de dedos: mans en forma de balón sobre a fronte e extensión de brazos e pernas', 30),
('Práctica · Voleibol', 2, 'Toque de antebrazo: brazos estendidos e xuntos, golpeo cos antebrazos e flexión de pernas', 30),
('Práctica · Voleibol', 3, 'Saque de abaixo: o balón pasa a rede e cae dentro do campo contrario', 20),
('Práctica · Voleibol', 4, 'Desprazamento e colocación baixo o balón antes de golpear', 20)
on conflict do nothing;

-- Niveis do alumnado que xa ten marca na práctica de voleibol: arredor da súa marca (nivel ≈ marca / 2,5)
insert into acadan (dni_expediente, nome_proba, numero_indicador, data, nivel)
select r.dni_expediente, r.nome_proba, i.numero_indicador, r.data,
       greatest(1, least(4, round(r.marca / 2.5 + (random() - 0.5) * 1.4)))::smallint
from realizan r join indicador i on i.nome_proba = r.nome_proba
where r.nome_proba = 'Práctica · Voleibol' and r.n_intento = 1
on conflict do nothing;
-- A nota da proba sae da rúbrica: media ponderada dos niveis × 2,5 (nivel 4 = 10)
update realizan r set marca = x.nota
from (select a.dni_expediente, a.data, round(sum(a.nivel * i.peso) / sum(i.peso) * 2.5, 2) nota
      from acadan a join indicador i using (nome_proba, numero_indicador)
      where a.nome_proba = 'Práctica · Voleibol' group by 1, 2) x
where r.nome_proba = 'Práctica · Voleibol' and r.dni_expediente = x.dni_expediente and r.data = x.data and r.n_intento = 1;

-- INCIDENCIAS de exemplo
with sesion as (
  select distinct on (grupo) data_hora, grupo, codigo_centro from clases_diarias
  where codigo_centro = '99999999' and grupo in ('1º ESO A', '3º ESO A', '4º ESO A')
    and data_hora between '2026-12-09' and '2026-12-19' and obxectivo not like 'Avaliación: %'
  order by grupo, data_hora desc
), novas as (
  insert into incidencia (data_hora, grupo, codigo_centro, tipo, descricion)
  select data_hora, grupo, codigo_centro,
         case grupo when '1º ESO A' then 'Accidente' when '3º ESO A' then 'Material' else 'Conflito' end,
         case grupo when '1º ESO A' then 'Caída leve nun lanzamento de balonmán; xeo e avisouse á familia. Volveu á clase.'
                    when '3º ESO A' then 'A rede de voleibol da pista 2 do pavillón está rota: comunicado ao conserxe.'
                    else 'Discusión durante o partido de práctica; falouse cos dous ao rematar e pediron desculpas.' end
  from sesion returning id_incidencia, grupo, data_hora
)
insert into implican (id_incidencia, dni_expediente)
select n.id_incidencia, a.dni_expediente
from novas n cross join lateral (
  select x.dni_expediente from asisten_a x where x.grupo = n.grupo and x.data_hora = n.data_hora
  order by x.dni_expediente limit (case n.grupo when '4º ESO A' then 2 when '1º ESO A' then 1 else 0 end)) a;

commit;
select (select count(*) from horario) horario, (select count(*) from dias_non_lectivos) non_lectivos,
       (select count(*) from indicador) indicadores, (select count(*) from acadan) niveis,
       (select count(*) from incidencia) incidencias, (select count(*) from implican) implicados;
