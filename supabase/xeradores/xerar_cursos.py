# Xera supabase/datos_mais_cursos.sql: grupos novos de Xoán e programación de todo o curso 2026-27
# baseada nas unidades didácticas do IES Santiago Basanta Silva (Vilalba), curso 2025-26.
import random, datetime as dt
random.seed(2026)
D = dt.date
P = "00000000T"; C = "99999999"; CA = "2026-27"

# ---------- calendario ----------
TRIM = {1: (D(2026, 9, 10), D(2026, 12, 19)), 2: (D(2027, 1, 8), D(2027, 3, 26)), 3: (D(2027, 4, 5), D(2027, 6, 19))}
NON_LECTIVOS = {D(2026, 10, 12), D(2026, 12, 7), D(2026, 12, 8), D(2027, 2, 8), D(2027, 2, 9), D(2027, 2, 10),
                D(2027, 3, 19), D(2027, 5, 17)} | {D(2027, 3, 22) + dt.timedelta(i) for i in range(8)}

# ---------- horario semanal de Xoán (0 = luns) ----------
HORARIO = {
    "1º ESO A": [(0, "09:00"), (2, "09:00")], "2º ESO A": [(1, "11:00"), (3, "11:00")],
    "3º ESO A": [(0, "10:00"), (3, "09:00")], "3º ESO C": [(1, "10:00"), (4, "12:00")],
    "4º ESO A": [(1, "09:00"), (4, "10:00")], "4º ESO B": [(2, "10:00"), (4, "09:00")],
    "4º ESO E": [(0, "13:00"), (3, "13:00")],
    "1º BAC A": [(0, "12:00"), (2, "12:00"), (3, "12:00")], "1º BAC B": [(0, "11:00"), (2, "11:00"), (4, "11:00")],
    "1º BAC C": [(1, "12:00"), (2, "13:00"), (3, "10:00")],
}
CURSO = lambda g: g.rsplit(" ", 1)[0]

CF, HM, XD, EC, AMN, TE = "Condición física", "Habilidades motrices", "Xogos e deportes", "Expresión corporal", "Actividades no medio natural", "Teoría"
PAV, XIM, EXT, AULA = "Pavillón", "Ximnasio", "Pistas exteriores", "Aula"
# (título da UD, tipo de clase, lugar, sesións na programación real, contidos en orde)
UD = {
 "1º ESO": {1: [("Acondicionamento físico saudable", CF, XIM, 10, ["quecemento xeral", "resistencia aeróbica", "flexibilidade", "forza co propio peso", "control da frecuencia cardíaca"]),
                ("Habilidades motrices básicas", HM, PAV, 6, ["desprazamentos", "xiros", "saltos", "lanzamentos e recepcións"]),
                ("Habilidades ximnásticas básicas", HM, XIM, 10, ["volteta adiante", "volteta atrás", "equilibrios", "roda lateral", "encadeamentos"]),
                ("Deportes de equipo: balonmán", XD, PAV, 13, ["pase e recepción", "bote", "lanzamento", "defensa", "xogo reducido", "partido"])],
            2: [("Malabares", HM, XIM, 6, ["panos", "pelotas", "diábolo", "montaxe final"]),
                ("Actividades no medio natural", AMN, EXT, 10, ["plano do centro", "orientar o mapa", "carreira de orientación", "nós e cabuxería"]),
                ("Deportes de equipo: fútbol sala", XD, PAV, 13, ["condución", "pase", "tiro", "xogo posicional", "partido"])],
            3: [("Xogos populares e tradicionais", XD, EXT, 6, ["a chave", "os bolos", "carreira de sacos", "xogos galegos"]),
                ("Bádminton", XD, PAV, 10, ["empuñadura e clear", "dropshot", "saque", "partido individual", "dobres"]),
                ("Deportes de equipo: baloncesto", XD, PAV, 14, ["bote", "pase", "entrada", "tiro", "partido"])]},
 "2º ESO": {1: [("Coido o meu corpo", CF, XIM, 11, ["hixiene postural", "quecemento autónomo", "resistencia aeróbica", "flexibilidade", "alimentación saudable"]),
                ("Xogamos con palas e raquetas", XD, PAV, 16, ["palas: dereita e revés", "palas: saque", "palas: partidos", "bádminton básico"])],
            2: [("Probamos un deporte alternativo", XD, PAV, 11, ["kin-ball", "ultimate", "floorball"]),
                ("Expresámonos co corpo", EC, XIM, 9, ["ritmo", "mimo", "coreografía"]),
                ("Practicamos un deporte colectivo", XD, PAV, 14, ["técnica individual", "táctica básica", "xogo reducido", "partido"])],
            3: [("Baloncesto", XD, PAV, 13, ["bote e pase", "entrada", "tiro", "defensa", "partido"]),
                ("Iniciación ao adestramento funcional", CF, XIM, 5, ["patróns de movemento", "circuíto funcional"]),
                ("Iniciámonos nun deporte novidoso", XD, PAV, 13, ["regras e material", "técnica básica", "xogo reducido", "partido"]),
                ("Descubrimos outros espazos", AMN, EXT, 4, ["actividade na contorna do centro"])]},
 "3º ESO": {1: [("Condición física e saúde", CF, XIM, 13, ["autoadestramento", "ergonomía", "resistencia", "forza", "flexibilidade", "alimentación"]),
                ("Voleibol", XD, PAV, 13, ["toque de dedos", "antebrazo", "saque", "recepción", "colocación e remate", "partido"])],
            2: [("Baloncesto", XD, PAV, 10, ["bote e pase", "entrada", "tiro", "defensa", "partido"]),
                ("Acrosport", EC, XIM, 7, ["figuras por parellas", "tríos", "figuras en grupo", "montaxe"]),
                ("Expresión corporal", EC, XIM, 3, ["coreografía con figuras e música"])],
            3: [("Bádminton", XD, PAV, 10, ["clear", "dropshot", "saque", "partido", "dobres"]),
                ("Orientación no recinto do centro", AMN, EXT, 5, ["mapa do centro", "carreira de orientación"]),
                ("Xogos e deportes alternativos", XD, PAV, 5, ["indiaca", "kin-ball", "ultimate"])]},
 "4º ESO": {1: [("Condición física e saúde", CF, XIM, 15, ["autoadestramento", "ergonomía", "resistencia", "forza", "flexibilidade", "alimentación"]),
                ("Voleibol", XD, PAV, 15, ["toque de dedos", "antebrazo", "saque", "recepción", "colocación e remate", "sistemas de xogo", "partido"])],
            2: [("Bádminton", XD, PAV, 10, ["clear", "dropshot", "smash", "saque", "partido"]),
                ("Fútbol sala", XD, PAV, 10, ["condución e pase", "tiro", "defensa", "ataque organizado", "partido"])],
            3: [("Orientación no medio natural", AMN, EXT, 10, ["lectura do mapa", "uso do compás", "carreira de orientación", "saída á contorna"]),
                ("Unihockey", XD, PAV, 10, ["condución", "pase", "tiro", "partido"])]},
 "1º BAC": {1: [("Métodos de adestramento", CF, XIM, 15, ["carreira continua", "fartlek", "circuíto", "HIIT", "adestramento funcional"]),
                ("Avaliación da condición física", CF, XIM, 9, ["protocolos dos tests", "interpretar os baremos"]),
                ("Planificación do adestramento", TE, AULA, 4, ["principios do adestramento", "o meu plan persoal"]),
                ("Voleibol", XD, PAV, 22, ["toque de dedos", "antebrazo", "saque", "recepción", "remate", "bloqueo", "sistemas de xogo", "partido"])],
            2: [("Bádminton", XD, PAV, 18, ["clear", "dropshot", "smash", "saque", "táctica", "dobres", "torneo"]),
                ("Pilates", CF, XIM, 9, ["respiración e centro", "estabilidade", "secuencia básica"]),
                ("Primeiros auxilios", TE, AULA, 4, ["PAS: protexer, avisar, socorrer", "RCP básica", "lesións deportivas"])],
            3: [("Rugby-cinta", XD, EXT, 9, ["pase cara atrás", "avance e ensaio", "partido"]),
                ("Béisbol", XD, EXT, 9, ["lanzamento", "bateo", "carreira de bases", "partido"]),
                ("Datchball", XD, PAV, 6, ["regras", "lanzamento e esquiva", "partido"])]},
}
# Probas de cada trimestre (iguais para todo o departamento) e data a partir da que se fai cada unha
PROBAS = {1: [("Salto horizontal", D(2026, 10, 13), XIM), ("Velocidade 50 m", D(2026, 10, 20), PAV), ("Course Navette", D(2026, 11, 3), PAV), ("Exame teórico", D(2026, 12, 1), AULA)],
          2: [("Lanzamento de balón medicinal", D(2027, 2, 1), EXT), ("Course Navette", D(2027, 2, 15), PAV), ("Exame teórico", D(2027, 3, 15), AULA)],
          3: [("Salto horizontal", D(2027, 4, 19), XIM), ("Velocidade 50 m", D(2027, 5, 3), PAV), ("Course Navette", D(2027, 5, 24), PAV), ("Exame teórico", D(2027, 6, 7), AULA)]}

def datas(grupo, t):
    a, b = TRIM[t]; out = []; d = a
    while d <= b:
        for wd, h in HORARIO[grupo]:
            if d.weekday() == wd and d not in NON_LECTIVOS: out.append((d, h))
        d += dt.timedelta(1)
    return out

clases = []   # (data, hora, grupo, obxectivo, tipo, lugar, proba ou None)
for g in HORARIO:
    for t in (1, 2, 3):
        ds = datas(g, t); usadas = {}
        for proba, desde, lugar in PROBAS[t]:
            if g == "2º ESO A" and t == 1: desde += dt.timedelta(2)   # as marcas de 2º ESO xa gardadas son de xoves
            i = next(i for i, (d, h) in enumerate(ds) if d >= desde and i not in usadas)
            usadas[i] = (proba, lugar)
        libres = [i for i in range(len(ds)) if i not in usadas]
        uds = UD[CURSO(g)][t]; tot = sum(u[3] for u in uds)
        n = [round(len(libres) * u[3] / tot) for u in uds]; n[-1] = len(libres) - sum(n[:-1])
        seq = []
        for u, k in zip(uds, n):
            for j in range(k):
                cont = u[4][min(j * len(u[4]) // max(k, 1), len(u[4]) - 1)]
                seq.append((f"{u[0]}: {cont}", u[1], u[2]))
        it = iter(seq)
        for i, (d, h) in enumerate(ds):
            if i in usadas:
                proba, lugar = usadas[i]
                clases.append((d, h, g, f"Avaliación: {proba}", "Avaliación", lugar, proba))
            else:
                o, tp, lg = next(it); clases.append((d, h, g, o, tp, lg, None))

# ---------- alumnado novo ----------
MUL = "Uxía Antía Noa Iria Sabela Laura Lucía Carme Xiana Alba Martina Nerea Lara Aldara Ainhoa Andrea Paula Sara Claudia Olalla Rut Icía Mar Xulia Candela Valeria Emma Irene Lía Maia Naiara Eva Celia Ánxela Carla Daniela Helena Marta Sofía Ana".split()
HOM = "Brais Martín Iago Xoel Hugo Pablo Daniel Lois Anxo Mateo Adrián Nicolás Xabier Roi Breogán Antón Diego Manuel Alejandro Óscar Iván David Marcos Samuel Lucas Álex Gael Bruno Rubén Xurxo Uxío Fernando Sergio Teo Leo Aarón Víctor Andrés Miguel Simón".split()
APE = "Rodríguez Rey Vázquez Barreiro Varela Seoane Pazos López Couto Iglesias Mosquera Lorenzo Fernández Novoa Castro García Fraga Freire Teixeira Souto Pena Carballo Rivas Ferreiro Lamas Quiroga Arias Sanmartín Neira Vilariño Cabana Prieto Méndez Losada Bouzas Gómez Pérez Martínez Sánchez Alonso Castiñeira Lage Tato Sobrado Saavedra".split()
NOVOS = {"3º ESO A": (20, 2012), "3º ESO C": (20, 2012), "4º ESO A": (20, 2011), "4º ESO B": (20, 2011), "4º ESO E": (20, 2011),
         "1º BAC A": (22, 2010), "1º BAC B": (22, 2010), "1º BAC C": (22, 2010)}
alumnos = []; vistos = set(); num = 3001
for g, (n, ano) in NOVOS.items():
    for _ in range(n):
        while True:
            sexo = random.choice(["Muller", "Home"])
            nome = random.choice(MUL if sexo == "Muller" else HOM)
            ap = " ".join(random.sample(APE, 2))
            if (nome, ap) not in vistos: vistos.add((nome, ap)); break
        nac = D(ano, 1, 1) + dt.timedelta(random.randrange(365))
        exp = f"EXP-{num}"; num += 1
        import unicodedata
        lim = "".join(c for c in unicodedata.normalize("NFD", nome.lower()) if unicodedata.category(c) != "Mn")
        alumnos.append((exp, nome, ap, nac, f"{lim}.{exp.lower()}@alumnado.exemplo", f"6000{num:05d}", f"Rúa do Exemplo {num - 3000}, Lugo", sexo, g))

q = lambda s: "'" + str(s).replace("'", "''") + "'"
L = []
L.append("""-- =====================================================================
-- MÁIS CURSOS PARA XOÁN (datos de exemplo inventados para a presentación)
-- Programación baseada nas unidades didácticas do Dpto. de EF do IES Santiago
-- Basanta Silva (Vilalba, Lugo), curso 2025-26. Calendario escolar de Galicia 2026-27.
-- Grupos: 1º ESO A, 2º ESO A, 3º ESO A, 3º ESO C, 4º ESO A, 4º ESO B, 4º ESO E, 1º BAC A, B e C
-- =====================================================================
begin;
select setseed(0.61);

-- Clase de proba feita a man o 06/12/2026 ás 22:11 en 1º ESO A
delete from asisten_a where grupo = '1º ESO A' and data_hora = '2026-12-06 22:11' and codigo_centro = '99999999';
delete from imparte   where grupo = '1º ESO A' and data_hora = '2026-12-06 22:11' and codigo_centro = '99999999';
delete from clases_diarias where grupo = '1º ESO A' and data_hora = '2026-12-06 22:11' and codigo_centro = '99999999';

-- BAREMO para 15, 16 e 17 anos (mesmas fórmulas ca os de 12-14)
create temp table param (nome text, base numeric, paso numeric, extra_home numeric, por_ano numeric, dec int) on commit drop;
insert into param values
  ('Salto horizontal',              1.45,  0.06,  0.10,  0.05, 2),
  ('Velocidade 50 m',               9.00, -0.15, -0.40, -0.20, 2),
  ('Course Navette',                4.00,  0.50,  1.00,  0.50, 1),
  ('Lanzamento de balón medicinal', 4.50,  0.25,  0.80,  0.40, 2);
insert into baremo (nome_proba, idade, sexo, nota, marca_necesaria)
select p.nome, i, s, n, round(p.base + (n - 5) * p.paso + case when s = 'Home' then p.extra_home else 0 end + (i - 12) * p.por_ano, p.dec)
from param p, generate_series(15, 17) i, unnest(array['Muller', 'Home']) s, generate_series(1, 10) n
on conflict do nothing;

-- AVALIACIÓN, CONTÉN (30 · 30 · 40) e PERTENCEN A dos cursos novos
insert into avaliacion (curso_academico, curso, codigo_centro, data_avaliacion_final)
select '2026-27', c, '99999999', '2027-06-22' from unnest(array['3º ESO', '4º ESO', '1º BAC']) c on conflict do nothing;
insert into conten (curso_academico, numero, curso, codigo_centro, peso_trimestre)
select '2026-27', t, c, '99999999', case t when 3 then 40 else 30 end
from unnest(array['3º ESO', '4º ESO', '1º BAC']) c, generate_series(1, 3) t on conflict do nothing;
insert into pertencen_a (nome_proba, curso_academico, curso, codigo_centro, trimestre, peso_probas)
select p, '2026-27', c, '99999999', t, w
from unnest(array['3º ESO', '4º ESO', '1º BAC']) c,
     (values ('Salto horizontal', 1, 1), ('Velocidade 50 m', 1, 1), ('Course Navette', 1, 2), ('Exame teórico', 1, 1),
             ('Lanzamento de balón medicinal', 2, 1), ('Course Navette', 2, 2), ('Exame teórico', 2, 1),
             ('Salto horizontal', 3, 1), ('Velocidade 50 m', 3, 1), ('Course Navette', 3, 2), ('Exame teórico', 3, 1)) v(p, t, w)
on conflict do nothing;
""")
L.append("-- ALUMNOS novos (nº expediente, nome, apelidos, nacemento, sexo, grupo) e REXISTRA con Xoán")
L.append("create temp table novos (n int, nome text, apelidos text, nac date, sexo text, grupo text) on commit drop;")
L.append("insert into novos values\n" + ",\n".join(f"({a[0][4:]},{q(a[1])},{q(a[2])},'{a[3]}','{a[7][0]}',{q(a[8])})" for a in alumnos) + ";")
L.append("""insert into alumnos (dni_expediente, nome, apelidos, data_nacemento, correo, telefono, enderezo, sexo, codigo_centro)
select 'EXP-' || n, nome, apelidos, nac,
       translate(lower(nome), 'áéíóúñ', 'aeiouñ') || '.exp-' || n || '@alumnado.exemplo',
       '6000' || lpad((n + 1)::text, 5, '0'), 'Rúa do Exemplo ' || (n - 2999) || ', Lugo',
       case sexo when 'M' then 'Muller' else 'Home' end, '99999999'
from novos;
insert into rexistra (dni_profe, dni_expediente, curso_academico, grupo)
select '00000000T', 'EXP-' || n, '2026-27', grupo from novos;""")
L.append("""
-- AVALÍANSE: porcentaxes do IES Basanta Silva (físicas 40 · escritas 40 · actitude diaria 20), os 3 trimestres
insert into avalianse (dni_expediente, curso_academico, numero, porcentaxe_probas_fisicas, porcentaxe_probas_escritas, porcentaxe_avaliacion_diaria)
select dni_expediente, '2026-27', t, 40, 40, 20 from rexistra, generate_series(1, 3) t
where dni_profe = '00000000T' and grupo not in ('1º ESO A', '2º ESO A') on conflict do nothing;
""")
L.append("-- CLASES DIARIAS: programación de todo o curso dos 10 grupos (as 8 sesións que xa había en 1º e 2º ESO axústanse á programación)")
tipos = sorted({(c[3], c[4], c[5]) for c in clases}); ix = {t: i for i, t in enumerate(tipos)}
L.append("create temp table sesion (k int, obxectivo text, tipo text, lugar text) on commit drop;")
L.append("insert into sesion values\n" + ",\n".join(f"({i},{q(o)},{q(t)},{q(l)})" for i, (o, t, l) in enumerate(tipos)) + ";")
hor_rows = ",\n".join(f"({q(g)},{wd + 1},'{h}')" for g, hs in HORARIO.items() for wd, h in hs)
L.append("-- Horario semanal de Xoán (1 = luns) e días sen clase do calendario escolar de Galicia 2026-27")
L.append("create temp table horario (grupo text, dia int, hora time) on commit drop;")
L.append("insert into horario values\n" + hor_rows + ";")
L.append("create temp table festivos (d date) on commit drop;")
L.append("insert into festivos values " + ",".join(f"('{d}')" for d in sorted(NON_LECTIVOS)) + ";")
L.append("-- Sesión de cada clase, en orde de data, por grupo (número = sesión da táboa anterior)")
L.append("create temp table orde (grupo text, ks int[]) on commit drop;")
L.append("insert into orde values\n" + ",\n".join(f"({q(g)},'{{{','.join(str(ix[(c[3], c[4], c[5])]) for c in clases if c[2] == g)}}}')" for g in HORARIO) + ";")
L.append("""create temp table prog on commit drop as
select h.grupo, d::date + h.hora as data_hora,
       row_number() over (partition by h.grupo order by d) as n
from trimestre t
cross join generate_series(t.data_inicio, t.data_fin, interval '1 day') d
join horario h on h.dia = extract(isodow from d)
where t.curso_academico = '2026-27' and d::date not in (select d from festivos);""")
L.append("""insert into clases_diarias (data_hora, grupo, codigo_centro, obxectivo, tipo_de_clase, lugar)
select p.data_hora, p.grupo, '99999999', s.obxectivo, s.tipo, s.lugar
from prog p join orde o using (grupo) join sesion s on s.k = o.ks[p.n]
on conflict (data_hora, grupo, codigo_centro) do update set obxectivo = excluded.obxectivo, tipo_de_clase = excluded.tipo_de_clase, lugar = excluded.lugar;""")

L.append("""
insert into imparte (dni_profe, data_hora, grupo, codigo_centro, funcion)
select '00000000T', data_hora, grupo, codigo_centro, 'Titular' from clases_diarias
where codigo_centro = '99999999' and grupo in (select distinct grupo from rexistra where dni_profe = '00000000T')
on conflict do nothing;

-- ASISTEN A: clases xa pasadas que aínda non tiñan asistencia (un 8 % falta)
insert into asisten_a (dni_expediente, data_hora, grupo, codigo_centro, puntualidade, roupa_axeitada_hixiene, participacion_esforzo,
                       companeirismo_xogo_limpo, coidado_material_instalacions, respecto, atencion_cumprimento_explicacions)
select r.dni_expediente, c.data_hora, c.grupo, c.codigo_centro,
       (random() < 0.90)::int,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end,
       (random() < 0.90)::int, (random() < 0.90)::int,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end
from clases_diarias c
join rexistra r on r.grupo = c.grupo and r.dni_profe = '00000000T' and r.curso_academico = '2026-27'
where c.codigo_centro = '99999999' and c.data_hora < '2026-12-07'
  and not exists (select 1 from asisten_a x where x.grupo = c.grupo and x.data_hora = c.data_hora and x.codigo_centro = c.codigo_centro)
  and random() > 0.08;
""")
pasadas = sorted({(c[2], c[6], c[0]) for c in clases if c[6] and c[0] < D(2026, 12, 7) and CURSO(c[2]) not in ("1º ESO", "2º ESO")})
L.append("-- REALIZAN: probas do 1º trimestre xa feitas nos grupos novos (nivel de cada alumno de 3,5 a 9,5)")
L.append("with datas(grupo, nome_proba, data) as (values\n" + ",\n".join(f"  ({q(g)}, {q(p)}, date '{d}')" for g, p, d in pasadas) + "),")
L.append("""nivel as (
  select r.dni_expediente, a.sexo, extract(year from d.data) - extract(year from a.data_nacemento) as idade,
         d.nome_proba, d.data, 3.5 + random() * 6 as nota_obx
  from rexistra r join alumnos a using (dni_expediente) join datas d on d.grupo = r.grupo
  where r.dni_profe = '00000000T' and d.nome_proba <> 'Exame teórico')
insert into realizan (dni_expediente, nome_proba, data, n_intento, marca)
select n.dni_expediente, n.nome_proba, n.data, i,
       round((p.base + (n.nota_obx - 5) * p.paso + case when n.sexo = 'Home' then p.extra_home else 0 end
             + (n.idade - 12) * p.por_ano + (random() - 0.5) * abs(p.paso))::numeric, p.dec)
from nivel n join param p on p.nome = n.nome_proba join probas pr on pr.nome_proba = n.nome_proba
cross join lateral generate_series(1, pr.intentos_permitidos) i
on conflict do nothing;
""")
L.append("with datas(grupo, data) as (values\n" + ",\n".join(f"  ({q(g)}, date '{d}')" for g, p, d in pasadas if p == "Exame teórico") + ")")
L.append("""insert into realizan (dni_expediente, nome_proba, data, n_intento, marca)
select r.dni_expediente, 'Exame teórico', d.data, 1, round((4 + random() * 6) * 2) / 2
from rexistra r join datas d on d.grupo = r.grupo where r.dni_profe = '00000000T'
on conflict do nothing;

commit;""")
open("/home/claude/app_avaliaci-n_ef/supabase/datos_mais_cursos.sql", "w", encoding="utf-8").write("\n".join(L) + "\n")
print(len(alumnos), "alumnos;", len(clases), "clases;", len(pasadas), "probas pasadas")
from collections import Counter
print(Counter((c[2]) for c in clases))
print([c for c in clases if c[2] == "4º ESO B" and c[0] >= D(2026, 12, 9)][:3])
print([c for c in clases if c[2] == "1º ESO A" and c[6]][:4])
