-- =====================================================================
-- DATOS DE EXEMPLO INVENTADOS para a presentación (versión anterior ao cambio de CENTRO EDUCATIVO: xa están cargados e a migración 20261206233000 adaptounos)
-- (nomes, DNI, correos e teléfonos ficticios; non son persoas reais)
-- 1 profe · 25 alumnos/as en 2 grupos · 5 probas (4 físicas + 1 escrita)
-- baremos · 3 trimestres · clases, asistencia e marcas do 1º trimestre
-- =====================================================================
begin;
select setseed(0.30);  -- os números "ao chou" saen sempre iguais

insert into profesor (dni, nome, correo, data_nacemento, telefono) values
  ('00000000T', 'Xoán Pereira Lago', 'xoan.pereira@centro.exemplo', '1985-03-14', '600000000');

insert into tipo_de_resultado (medida, unidade, mellor_resultado) values
  ('Distancia', 'm', 'Maior'), ('Tempo', 's', 'Menor'),
  ('Períodos', 'períodos', 'Maior'), ('Puntuación', 'puntos', 'Maior');

insert into probas (nome_proba, tipo, intentos_permitidos, marca_que_conta, medida) values
  ('Salto horizontal', 'Física', 2, 'Mellor intento', 'Distancia'),
  ('Velocidade 50 m', 'Física', 2, 'Mellor intento', 'Tempo'),
  ('Course Navette', 'Física', 1, 'Mellor intento', 'Períodos'),
  ('Lanzamento de balón medicinal', 'Física', 2, 'Mellor intento', 'Distancia'),
  ('Exame teórico', 'Escrita', 1, 'Mellor intento', 'Puntuación');

-- Parámetros de cada proba física para inventar baremos e marcas:
-- base = marca para un 5 (muller de 12 anos); paso = canto cambia a marca por cada punto de nota
create temp table param (nome text, base numeric, paso numeric, extra_home numeric, por_ano numeric, dec int) on commit drop;
insert into param values
  ('Salto horizontal',              1.45,  0.06,  0.10,  0.05, 2),
  ('Velocidade 50 m',               9.00, -0.15, -0.40, -0.20, 2),
  ('Course Navette',                4.00,  0.50,  1.00,  0.50, 1),
  ('Lanzamento de balón medicinal', 4.50,  0.25,  0.80,  0.40, 2);

-- BAREMO: marca necesaria para cada nota (1-10), idade (12-14) e sexo. Exame teórico sen baremo.
insert into baremo (nome_proba, idade, sexo, nota, marca_necesaria)
select p.nome, i, s, n,
       round(p.base + (n - 5) * p.paso + case when s = 'Home' then p.extra_home else 0 end + (i - 12) * p.por_ano, p.dec)
from param p, generate_series(12, 14) i, unnest(array['Muller', 'Home']) s, generate_series(1, 10) n;

insert into alumnos (dni_expediente, nome_apelidos, data_nacemento, correo, telefono, enderezo, sexo) values
  ('EXP-2041', 'Brais Rodríguez Rey',      '2014-01-08', 'brais.exp-2041@alumnado.exemplo',   '600000100', 'Rúa do Exemplo 1, Lugo',  'Home'),
  ('EXP-2042', 'Uxía Vázquez Barreiro',    '2014-07-19', 'uxia.exp-2042@alumnado.exemplo',    '600000101', 'Rúa do Exemplo 2, Lugo',  'Muller'),
  ('EXP-2043', 'Martín Varela Seoane',     '2014-05-21', 'martin.exp-2043@alumnado.exemplo',  '600000102', 'Rúa do Exemplo 3, Lugo',  'Home'),
  ('EXP-2044', 'Iago Varela Pazos',        '2014-08-10', 'iago.exp-2044@alumnado.exemplo',    '600000103', 'Rúa do Exemplo 4, Lugo',  'Home'),
  ('EXP-2045', 'Antía López Couto',        '2014-05-10', 'antia.exp-2045@alumnado.exemplo',   '600000104', 'Rúa do Exemplo 5, Lugo',  'Muller'),
  ('EXP-2046', 'Xoel Vázquez Iglesias',    '2014-02-05', 'xoel.exp-2046@alumnado.exemplo',    '600000105', 'Rúa do Exemplo 6, Lugo',  'Home'),
  ('EXP-2047', 'Noa Mosquera Lorenzo',     '2014-06-04', 'noa.exp-2047@alumnado.exemplo',     '600000106', 'Rúa do Exemplo 7, Lugo',  'Muller'),
  ('EXP-2048', 'Hugo Fernández Rey',       '2014-12-17', 'hugo.exp-2048@alumnado.exemplo',    '600000107', 'Rúa do Exemplo 8, Lugo',  'Home'),
  ('EXP-2049', 'Iria Pazos Rodríguez',     '2014-09-21', 'iria.exp-2049@alumnado.exemplo',    '600000108', 'Rúa do Exemplo 9, Lugo',  'Muller'),
  ('EXP-2050', 'Pablo Otero Mosquera',     '2014-11-11', 'pablo.exp-2050@alumnado.exemplo',   '600000109', 'Rúa do Exemplo 10, Lugo', 'Home'),
  ('EXP-2051', 'Daniel Novoa Couto',       '2014-03-02', 'daniel.exp-2051@alumnado.exemplo',  '600000110', 'Rúa do Exemplo 11, Lugo', 'Home'),
  ('EXP-2052', 'Sabela Seoane Castro',     '2014-01-21', 'sabela.exp-2052@alumnado.exemplo',  '600000111', 'Rúa do Exemplo 12, Lugo', 'Muller'),
  ('EXP-2053', 'Laura Barreiro Rey',       '2014-08-09', 'laura.exp-2053@alumnado.exemplo',   '600000112', 'Rúa do Exemplo 13, Lugo', 'Muller'),
  ('EXP-2054', 'Lucía Iglesias López',     '2013-10-09', 'lucia.exp-2054@alumnado.exemplo',   '600000113', 'Rúa do Exemplo 14, Lugo', 'Muller'),
  ('EXP-2055', 'Carme Otero Seoane',       '2013-03-27', 'carme.exp-2055@alumnado.exemplo',   '600000114', 'Rúa do Exemplo 15, Lugo', 'Muller'),
  ('EXP-2056', 'Lois Otero Vázquez',       '2013-05-14', 'lois.exp-2056@alumnado.exemplo',    '600000115', 'Rúa do Exemplo 16, Lugo', 'Home'),
  ('EXP-2057', 'Xiana Mosquera Novoa',     '2013-04-16', 'xiana.exp-2057@alumnado.exemplo',   '600000116', 'Rúa do Exemplo 17, Lugo', 'Muller'),
  ('EXP-2058', 'Anxo Lorenzo Novoa',       '2013-07-24', 'anxo.exp-2058@alumnado.exemplo',    '600000117', 'Rúa do Exemplo 18, Lugo', 'Home'),
  ('EXP-2059', 'Alba Pazos Vázquez',       '2013-07-22', 'alba.exp-2059@alumnado.exemplo',    '600000118', 'Rúa do Exemplo 19, Lugo', 'Muller'),
  ('EXP-2060', 'Martina Barreiro López',   '2013-11-27', 'martina.exp-2060@alumnado.exemplo', '600000119', 'Rúa do Exemplo 20, Lugo', 'Muller'),
  ('EXP-2061', 'Mateo Iglesias Otero',     '2013-05-17', 'mateo.exp-2061@alumnado.exemplo',   '600000120', 'Rúa do Exemplo 21, Lugo', 'Home'),
  ('EXP-2062', 'Nerea López Lorenzo',      '2013-03-10', 'nerea.exp-2062@alumnado.exemplo',   '600000121', 'Rúa do Exemplo 22, Lugo', 'Muller'),
  ('EXP-2063', 'Adrián Seoane Fernández',  '2013-12-07', 'adrian.exp-2063@alumnado.exemplo',  '600000122', 'Rúa do Exemplo 23, Lugo', 'Home'),
  ('EXP-2064', 'Lara Varela Barreiro',     '2013-06-18', 'lara.exp-2064@alumnado.exemplo',    '600000123', 'Rúa do Exemplo 24, Lugo', 'Muller'),
  ('EXP-2065', 'Nicolás Castro Pazos',     '2013-09-09', 'nicolas.exp-2065@alumnado.exemplo', '600000124', 'Rúa do Exemplo 25, Lugo', 'Home');

-- REXISTRA: o profe ten aos 25 este curso; nados en 2014 → 1º ESO A, en 2013 → 2º ESO A
insert into rexistra (dni_profe, dni_expediente, curso_academico, grupo)
select '00000000T', dni_expediente, '2026-27',
       case when extract(year from data_nacemento) = 2014 then '1º ESO A' else '2º ESO A' end
from alumnos;

insert into trimestre (curso_academico, numero, data_inicio, data_fin) values
  ('2026-27', 1, '2026-09-10', '2026-12-19'),
  ('2026-27', 2, '2027-01-08', '2027-03-26'),
  ('2026-27', 3, '2027-04-05', '2027-06-19');

insert into avaliacion (curso_academico, curso, data_avaliacion_final) values
  ('2026-27', '1º ESO', '2027-06-22'), ('2026-27', '2º ESO', '2027-06-22');

-- CONTÉN: peso de cada trimestre na nota final (30 % · 30 % · 40 %)
insert into conten (curso_academico, numero, curso, peso_trimestre)
select '2026-27', t, c, case t when 3 then 40 else 30 end
from unnest(array['1º ESO', '2º ESO']) c, generate_series(1, 3) t;

-- PERTENCEN A: que probas contan en cada trimestre e con que peso
insert into pertencen_a (nome_proba, curso_academico, curso, trimestre, peso_probas)
select p, '2026-27', c, t, w
from unnest(array['1º ESO', '2º ESO']) c,
     (values ('Salto horizontal', 1, 1), ('Velocidade 50 m', 1, 1), ('Course Navette', 1, 2), ('Exame teórico', 1, 1),
             ('Lanzamento de balón medicinal', 2, 1), ('Course Navette', 2, 2), ('Exame teórico', 2, 1),
             ('Salto horizontal', 3, 1), ('Velocidade 50 m', 3, 1), ('Course Navette', 3, 2), ('Exame teórico', 3, 1)) v(p, t, w);

-- AVALÍANSE (1º trimestre): 50 % físicas, 20 % escritas, 30 % diaria; Antía ten porcentaxes adaptadas
insert into avalianse (dni_expediente, curso_academico, numero, porcentaxe_probas_fisicas, porcentaxe_probas_escritas, porcentaxe_avaliacion_diaria)
select dni_expediente, '2026-27', 1,
       case when dni_expediente = 'EXP-2045' then 30 else 50 end,
       case when dni_expediente = 'EXP-2045' then 30 else 20 end,
       case when dni_expediente = 'EXP-2045' then 40 else 30 end
from alumnos;

insert into clases_diarias (data_hora, grupo, obxectivo, lugar) values
  ('2026-11-23 09:00', '1º ESO A', 'Resistencia aeróbica',   'Pista exterior'),
  ('2026-11-25 09:00', '1º ESO A', 'Velocidade de reacción', 'Pavillón'),
  ('2026-11-30 09:00', '1º ESO A', 'Saltos e coordinación',  'Pista exterior'),
  ('2026-12-02 09:00', '1º ESO A', 'Xogos cooperativos',     'Pavillón'),
  ('2026-11-24 11:00', '2º ESO A', 'Resistencia aeróbica',   'Pista exterior'),
  ('2026-11-26 11:00', '2º ESO A', 'Velocidade de reacción', 'Pavillón'),
  ('2026-12-01 11:00', '2º ESO A', 'Saltos e coordinación',  'Pista exterior'),
  ('2026-12-03 11:00', '2º ESO A', 'Xogos cooperativos',     'Pavillón');

insert into imparte (dni_profe, data_hora, grupo, funcion)
select '00000000T', data_hora, grupo, 'Titular' from clases_diarias;

-- ASISTEN A: cada alumno en cada clase do seu grupo (un 8 % falta: esa fila non se crea)
-- 👍/👎 → 1/0 (90 % ben) ; ✅/🟡/❌ → 2/1/0 (70 % / 25 % / 5 %)
insert into asisten_a
select r.dni_expediente, c.data_hora, c.grupo,
       (random() < 0.90)::int,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end,
       (random() < 0.90)::int,
       (random() < 0.90)::int,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end
from rexistra r
join clases_diarias c on c.grupo = r.grupo
where random() > 0.08;

-- REALIZAN (1º trimestre): cada alumno ten un "nivel" (nota de 3,5 a 9,5) e a marca sae do baremo ± un pouco
with datas(grupo, nome_proba, data) as (values
  ('1º ESO A', 'Salto horizontal', date '2026-10-14'), ('1º ESO A', 'Velocidade 50 m', date '2026-10-21'), ('1º ESO A', 'Course Navette', date '2026-11-04'),
  ('2º ESO A', 'Salto horizontal', date '2026-10-15'), ('2º ESO A', 'Velocidade 50 m', date '2026-10-22'), ('2º ESO A', 'Course Navette', date '2026-11-05')),
nivel as (
  select r.dni_expediente, a.sexo, extract(year from d.data) - extract(year from a.data_nacemento) as idade,
         d.nome_proba, d.data, 3.5 + random() * 6 as nota_obx
  from rexistra r join alumnos a using (dni_expediente) join datas d on d.grupo = r.grupo)
insert into realizan (dni_expediente, nome_proba, data, n_intento, marca)
select n.dni_expediente, n.nome_proba, n.data, i,
       round((p.base + (n.nota_obx - 5) * p.paso + case when n.sexo = 'Home' then p.extra_home else 0 end
             + (n.idade - 12) * p.por_ano + (random() - 0.5) * abs(p.paso))::numeric, p.dec)
from nivel n
join param p on p.nome = n.nome_proba
join probas pr on pr.nome_proba = n.nome_proba
cross join lateral generate_series(1, pr.intentos_permitidos) i;

-- Exame teórico (sen baremo: a puntuación xa é a nota), de 4 a 10 de medio en medio punto
insert into realizan (dni_expediente, nome_proba, data, n_intento, marca)
select dni_expediente, 'Exame teórico',
       case when grupo = '1º ESO A' then date '2026-12-02' else date '2026-12-03' end,
       1, round((4 + random() * 6) * 2) / 2
from rexistra;

commit;
