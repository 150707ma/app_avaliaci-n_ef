# Xera supabase/datos_unidades_didacticas.sql: unidades didácticas, criterios oficiais (resumo),
# pesos de cada criterio nas UD, probas prácticas, adaptacións e a avaliación diaria que faltaba do 1º trimestre.
# As UD son as da programación do Dpto. de EF do IES Santiago Basanta Silva (Vilalba), 2025-26.
# Os criterios son os do Decreto 156/2022 (ESO) e 157/2022 (1º BAC); a descrición é un resumo do texto oficial.
import re, pathlib
src = pathlib.Path(__file__).with_name("xerar_cursos.py").read_text(encoding="utf-8")
ns = {}
exec(src[src.index("CF, HM, XD"):src.index("# Probas de cada trimestre")], ns)   # UD = {curso: {trimestre: [(título, tipo, lugar, sesións, contidos)]}}
UD, CF, HM, XD, EC, AMN, TE = ns["UD"], ns["CF"], ns["HM"], ns["XD"], ns["EC"], ns["AMN"], ns["TE"]
q = lambda s: "'" + str(s).replace("'", "''") + "'"

# ---------------- CRITERIOS OFICIAIS (código, obxectivo, resumo) ----------------
CRIT = {
"1º ESO": [
 ("CA1.1","OBX1","Establecer secuencias sinxelas de actividade física orientadas á saúde a partir dunha valoración inicial."),
 ("CA1.2","OBX1","Aplicar rutinas de activación, dosificación do esforzo, alimentación, postura e hixiene."),
 ("CA1.3","OBX1","Adoptar medidas de prevención de lesións e recoñecer situacións de risco."),
 ("CA1.4","OBX1","Valorar como inflúen os comportamentos sociais na saúde e na convivencia."),
 ("CA1.5","OBX1","Explorar recursos e aplicacións dixitais para a actividade física, recoñecendo os seus riscos."),
 ("CA1.6","OBX3","Empregar habilidades sociais e o diálogo, rexeitando estereotipos e violencia."),
 ("CA2.1","OBX1","Adoptar medidas de prevención de lesións antes, durante e despois da actividade física."),
 ("CA2.2","OBX1","Aplicar protocolos básicos de primeiros auxilios."),
 ("CA2.3","OBX3","Actuar con deportividade, evitando a competitividade excesiva e valorando a ética."),
 ("CA2.4","OBX4","Preparar e participar en xogos tradicionais e actividades artístico-expresivas."),
 ("CA2.5","OBX5","Coñecer e aplicar as normas de seguridade individuais e colectivas."),
 ("CA3.1","OBX1","Explorar recursos dixitais para a actividade física, recoñecendo os seus riscos."),
 ("CA3.2","OBX2","Desenvolver proxectos motores e reconducir os procesos de traballo."),
 ("CA3.3","OBX2","Tomar decisións en situacións de xogo e deportivas."),
 ("CA3.4","OBX2","Empregar as habilidades motrices de forma eficiente e creativa."),
 ("CA3.5","OBX3","Colaborar en producións motrices de grupo asumindo distintos roles."),
 ("CA4.1","OBX3","Controlar as emocións e actuar con deportividade en distintos roles."),
 ("CA4.2","OBX3","Empregar habilidades sociais, resolver conflitos e rexeitar a discriminación."),
 ("CA4.3","OBX4","Analizar obxectivamente os deportes evitando estereotipos de xénero e capacidade."),
 ("CA5.1","OBX4","Participar en xogos e deportes ligados á cultura e ao patrimonio."),
 ("CA5.2","OBX4","Crear e representar composicións expresivas con ou sen música."),
 ("CA6.1","OBX1","Previr lesións e recoñecer riscos na actividade física."),
 ("CA6.2","OBX1","Recoñecer como afectan os comportamentos incívicos á saúde e á convivencia."),
 ("CA6.3","OBX5","Practicar de forma sustentable no medio urbano e natural, consciente da pegada ecolóxica."),
 ("CA6.4","OBX5","Aplicar as normas de seguridade na actividade no medio urbano e natural.")],
"2º ESO": [
 ("CA1.1","OBX1","Organizar secuencias de actividade física a partir dunha valoración inicial."),
 ("CA1.2","OBX1","Aplicar rutinas de activación, alimentación, postura e hixiene."),
 ("CA1.3","OBX1","Previr lesións e recoñecer situacións de risco."),
 ("CA1.4","OBX1","Analizar como inflúen os comportamentos sociais na saúde."),
 ("CA1.5","OBX1","Explorar recursos dixitais para a actividade física, recoñecendo os seus riscos."),
 ("CA1.6","OBX3","Empregar habilidades sociais e rexeitar estereotipos e violencia."),
 ("CA1.7","OBX4","Analizar obxectivamente os deportes evitando estereotipos."),
 ("CA2.1","OBX1","Adoptar con autonomía medidas de prevención de lesións."),
 ("CA2.2","OBX1","Aplicar protocolos de primeiros auxilios."),
 ("CA2.3","OBX1","Explorar recursos dixitais para a actividade física, recoñecendo os seus riscos."),
 ("CA2.4","OBX2","Desenvolver proxectos motores con autoavaliación e coavaliación."),
 ("CA2.5","OBX3","Actuar con deportividade e valorar a ética."),
 ("CA2.6","OBX5","Coñecer e aplicar as normas de seguridade."),
 ("CA3.1","OBX1","Explorar recursos dixitais para a actividade física, recoñecendo os seus riscos."),
 ("CA3.2","OBX2","Desenvolver proxectos motores con autoavaliación e coavaliación."),
 ("CA3.3","OBX2","Tomar decisións en situacións de xogo e deportivas."),
 ("CA3.4","OBX2","Empregar as habilidades motrices de forma eficiente e creativa."),
 ("CA3.5","OBX3","Colaborar en producións de grupo asumindo distintos roles."),
 ("CA4.1","OBX3","Controlar as emocións e actuar con deportividade."),
 ("CA4.2","OBX3","Empregar habilidades sociais e rexeitar a discriminación."),
 ("CA4.3","OBX4","Analizar obxectivamente os deportes evitando estereotipos de xénero e capacidade."),
 ("CA5.1","OBX4","Participar en xogos e deportes con raigame cultural."),
 ("CA5.2","OBX4","Crear e representar composicións expresivas."),
 ("CA6.1","OBX1","Adoptar con autonomía medidas de prevención de lesións."),
 ("CA6.2","OBX1","Analizar como afectan os comportamentos incívicos á saúde."),
 ("CA6.3","OBX5","Practicar de forma sustentable no medio urbano e natural."),
 ("CA6.4","OBX5","Aplicar as normas de seguridade no medio urbano e natural.")],
"3º ESO": [
 ("CA1.1","OBX1","Autorregular a actividade física segundo as necesidades individuais."),
 ("CA1.2","OBX1","Aplicar rutinas de activación e autorregular o esforzo."),
 ("CA1.3","OBX1","Rexeitar estereotipos corporais, de xénero e condutas de risco para a saúde."),
 ("CA1.4","OBX1","Empregar ferramentas dixitais para a actividade física."),
 ("CA2.1","OBX1","Aplicar protocolos específicos de primeiros auxilios."),
 ("CA2.2","OBX1","Empregar ferramentas dixitais para a actividade física."),
 ("CA2.3","OBX3","Asumir responsabilidades na organización de actividades."),
 ("CA2.4","OBX5","Coñecer e aplicar as normas de seguridade."),
 ("CA3.1","OBX1","Empregar ferramentas dixitais para a actividade física."),
 ("CA3.2","OBX2","Desenvolver proxectos motores con autoavaliación e coavaliación."),
 ("CA3.3","OBX2","Adaptarse a situacións motrices de alta incerteza."),
 ("CA3.4","OBX2","Empregar as habilidades motrices de forma eficiente e creativa."),
 ("CA3.5","OBX3","Colaborar tomando decisións de forma autónoma."),
 ("CA4.1","OBX3","Participar con ética deportiva e perseveranza."),
 ("CA4.2","OBX3","Empregar habilidades sociais e rexeitar a discriminación."),
 ("CA4.3","OBX4","Afrontar os estereotipos de xénero e as condutas sexistas."),
 ("CA5.1","OBX4","Practicar actividades rítmico-artísticas e relacionalas coa cultura."),
 ("CA5.2","OBX4","Crear e representar composicións e compartilas."),
 ("CA6.1","OBX1","Adoptar de forma responsable e autónoma medidas de prevención de lesións."),
 ("CA6.2","OBX5","Practicar de forma sustentable con accións que melloren os espazos."),
 ("CA6.3","OBX5","Asumir responsabilidades e aplicar as normas de seguridade.")],
"4º ESO": [
 ("CA1.1","OBX1","Planificar e autorregular a actividade física."),
 ("CA1.2","OBX1","Aplicar rutinas de activación, autoavaliación e dosificación do esforzo."),
 ("CA1.3","OBX1","Rexeitar estereotipos corporais, de xénero e condutas de risco para a saúde."),
 ("CA1.4","OBX1","Planificar e compartir a actividade física con ferramentas dixitais."),
 ("CA2.1","OBX1","Aplicar protocolos específicos de primeiros auxilios."),
 ("CA2.2","OBX1","Planificar e compartir a actividade física con ferramentas dixitais."),
 ("CA2.3","OBX2","Desenvolver proxectos motores con autoavaliación e coavaliación."),
 ("CA2.4","OBX3","Asumir responsabilidades na organización de actividades."),
 ("CA2.5","OBX5","Coñecer e aplicar as normas de seguridade."),
 ("CA3.1","OBX1","Planificar e compartir a actividade física con ferramentas dixitais."),
 ("CA3.2","OBX2","Desenvolver proxectos motores con autoavaliación e coavaliación."),
 ("CA3.3","OBX2","Adaptarse a situacións de alta incerteza e reflexionar sobre os resultados."),
 ("CA3.4","OBX2","Empregar as habilidades motrices de forma eficiente e creativa."),
 ("CA3.5","OBX3","Colaborar tomando decisións de forma autónoma."),
 ("CA4.1","OBX3","Asumir responsabilidades na organización de actividades con ética deportiva."),
 ("CA4.2","OBX3","Empregar habilidades sociais e rexeitar a discriminación."),
 ("CA4.3","OBX4","Afrontar os estereotipos de xénero e as condutas sexistas."),
 ("CA5.1","OBX4","Analizar a influencia social do deporte e os seus intereses económico-políticos."),
 ("CA5.2","OBX4","Crear e representar composicións e compartilas."),
 ("CA6.1","OBX1","Adoptar de forma responsable e autónoma medidas de prevención de lesións."),
 ("CA6.2","OBX5","Practicar de forma sustentable e mellorar as condicións dos espazos."),
 ("CA6.3","OBX5","Deseñar e organizar actividades aplicando as normas de seguridade.")],
"1º BAC": [
 ("CA1.1","OBX1","Planificar, realizar e avaliar un programa persoal de actividade física axeitado ás propias necesidades."),
 ("CA1.2","OBX1","Aplicar con autonomía hábitos de activación, autorregulación, alimentación, postura, relaxación e hixiene."),
 ("CA1.3","OBX1","Valorar criticamente os estereotipos corporais e as condutas de risco con criterios científicos."),
 ("CA1.4","OBX1","Usar aplicacións e dispositivos dixitais para xestionar a actividade física protexendo os datos persoais."),
 ("CA2.1","OBX1","Aplicar medidas de prevención de lesións e de primeiros auxilios seguindo as normas de seguridade."),
 ("CA2.2","OBX2","Desenvolver proxectos motores individuais ou cooperativos resolvendo imprevistos con eficacia e creatividade."),
 ("CA2.3","OBX3","Colaborar en proxectos e producións motrices con iniciativa e de forma coordinada."),
 ("CA3.1","OBX2","Desenvolver proxectos motores e xestionar situacións imprevistas."),
 ("CA3.2","OBX2","Resolver situacións de oposición, cooperación e cooperación-oposición adaptando as estratexias."),
 ("CA3.3","OBX2","Analizar os factores clave dos xestos técnicos, identificar erros comúns e propoñer melloras."),
 ("CA3.4","OBX3","Colaborar con iniciativa e coordinación para resolver imprevistos nos proxectos."),
 ("CA4.1","OBX3","Organizar e practicar actividades motrices variadas con interese, esforzo, liderado e empatía."),
 ("CA4.2","OBX3","Relacionarse co resto de participantes, resolver conflitos dialogando e rexeitar a discriminación e a violencia."),
 ("CA4.3","OBX4","Comprender a influencia cultural e social das prácticas motrices e rexeitar o contrario á igualdade."),
 ("CA5.1","OBX3","Organizar e practicar actividades motrices variadas valorando as súas saídas profesionais."),
 ("CA5.2","OBX4","Comprender a influencia cultural e social das principais prácticas motrices."),
 ("CA5.3","OBX4","Crear e representar composicións corporais individuais ou en grupo, con ou sen música."),
 ("CA6.1","OBX5","Promover e practicar actividades sustentables no medio urbano e natural, minimizando o impacto."),
 ("CA6.2","OBX5","Practicar e organizar actividades no medio natural e urbano aplicando as normas de seguridade.")],
}

# ---------------- Que criterios avalía cada tipo de UD en cada curso ----------------
# (criterio, instrumento); as porcentaxes por instrumento son as que Xoán xa usaba en cada grupo
PCT = {"1º ESO": {"Proba física": 50, "Proba escrita": 20, "Observación diaria": 30},
       "2º ESO": {"Proba física": 50, "Proba escrita": 20, "Observación diaria": 30}}
PCT_DEF = {"Proba física": 40, "Proba escrita": 40, "Observación diaria": 20}   # IES Basanta Silva
PCT_TEO = {"Proba escrita": 60, "Observación diaria": 40}
F, E, D = "Proba física", "Proba escrita", "Observación diaria"
PLANTILLA = {
 "1º ESO": {CF: [("CA1.1",F),("CA1.2",D),("CA2.1",E)], HM: [("CA3.4",F),("CA3.5",D),("CA2.1",E)],
            XD: [("CA3.4",F),("CA4.1",D),("CA4.3",E)], EC: [("CA5.2",F),("CA3.5",D),("CA2.4",E)],
            AMN: [("CA6.3",F),("CA6.4",D),("CA2.1",E)], "tradicional": [("CA5.1",F),("CA2.3",D),("CA4.3",E)]},
 "2º ESO": {CF: [("CA1.1",F),("CA1.2",D),("CA2.1",E)], XD: [("CA3.4",F),("CA4.1",D),("CA1.7",E)],
            EC: [("CA5.2",F),("CA3.5",D),("CA4.3",E)], AMN: [("CA6.3",F),("CA6.4",D),("CA2.1",E)]},
 "3º ESO": {CF: [("CA1.1",F),("CA1.2",D),("CA6.1",E)], XD: [("CA3.4",F),("CA4.1",D),("CA4.3",E)],
            EC: [("CA5.2",F),("CA3.5",D),("CA5.1",E)], AMN: [("CA6.2",F),("CA6.3",D),("CA6.1",E)]},
 "4º ESO": {CF: [("CA1.1",F),("CA1.2",D),("CA6.1",E)], XD: [("CA3.4",F),("CA4.1",D),("CA5.1",E)],
            AMN: [("CA6.2",F),("CA6.3",D),("CA6.1",E)]},
 "1º BAC": {CF: [("CA1.1",F),("CA1.2",D),("CA1.3",E)], XD: [("CA3.2",F),("CA4.2",D),("CA3.3",E)],
            "Planificación do adestramento": [("CA1.1",E),("CA1.2",D)],
            "Primeiros auxilios": [("CA2.1",E),("CA4.2",D)]},
}
MINIMO = {
 (F, CF): "Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.",
 (F, HM): "Realizar as habilidades traballadas de forma coordinada e segura.",
 (F, XD): "Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.",
 (F, EC): "Representar en grupo unha composición sinxela coordinada coa música.",
 (F, AMN): "Completar un percorrido de orientación sinxelo con seguridade.",
 (D, None): "Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.",
 (E, None): "Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.",
}
def plantilla(curso, titulo, tipo):
    p = PLANTILLA[curso]
    if titulo in p: return p[titulo]
    if titulo.startswith("Xogos populares") and "tradicional" in p: return p["tradicional"]
    return p.get(tipo) or p[XD]

# ---------------- Unidades didácticas de cada curso ----------------
CURSOS = ["1º ESO", "2º ESO", "3º ESO", "4º ESO", "1º BAC"]
uds = []        # (curso, numero, titulo, tipo, sesions, trimestre, peso)
for c in CURSOS:
    n = 0
    for t in (1, 2, 3):
        lista = [(u[0], u[1], u[3]) for u in UD[c][t]]
        if t > 1: lista = [("Seguimento da condición física", CF, 3 if t == 3 else 2)] + lista
        tot = sum(s for _, _, s in lista)
        pesos = [round(100 * s / tot) for _, _, s in lista]; pesos[-1] = 100 - sum(pesos[:-1])
        for (tit, tipo, s), p in zip(lista, pesos):
            n += 1; uds.append((c, n, tit, tipo, s, t, p))

L = ["""-- =====================================================================
-- UNIDADES DIDÁCTICAS E CRITERIOS (datos de exemplo de Xoán, Centro de exemplo, 2026-27)
-- Executar despois da migración 20261223190000 e antes da 20261223191000.
-- UD: programación do Dpto. de EF do IES Santiago Basanta Silva (Vilalba), 2025-26.
-- Criterios: Decreto 156/2022 (ESO) e 157/2022 (1º BAC); a descrición é un resumo do texto oficial.
-- =====================================================================
begin;
select setseed(0.23);
"""]
L.append("insert into criterio_avaliacion (codigo, curso, obxectivo, descricion) values\n" +
         ",\n".join(f"({q(cod)},{q(c)},{q(obx)},{q(d)})" for c in CURSOS for cod, obx, d in CRIT[c]) + "\non conflict do nothing;")
L.append("insert into unidade_didactica (curso_academico, curso, codigo_centro, numero_ud, titulo, sesions, trimestre, peso_ud) values\n" +
         ",\n".join(f"('2026-27',{q(c)},'99999999',{n},{q(tit)},{s},{t},{p})" for c, n, tit, tipo, s, t, p in uds) + ";")
# criterios de cada UD
rows = []
for c, n, tit, tipo, s, t, p in uds:
    pl = plantilla(c, tit, tipo)
    pct = PCT_TEO if all(i != F for _, i in pl) else PCT.get(c, PCT_DEF)
    for cod, instr in pl:
        assert any(cod == x[0] for x in CRIT[c]), (c, cod)
        mn = MINIMO.get((instr, tipo)) or MINIMO.get((instr, None)) or MINIMO[(F, XD)]
        rows.append(f"('2026-27',{q(c)},'99999999',{n},{q(cod)},{pct[instr]},{q(mn)},{q(instr)})")
L.append("insert into avaliase_con (curso_academico, curso, codigo_centro, numero_ud, codigo_criterio, peso, minimo_consecucion, instrumento) values\n" + ",\n".join(rows) + ";")

# probas prácticas das UD que non son de condición física nin teoría
practicas = sorted({tit for c, n, tit, tipo, s, t, p in uds if tipo in (HM, XD, EC, AMN)})
L.append("-- Probas prácticas: o profe puntúa de 0 a 10 a execución na última sesión de cada UD (sen baremo)")
L.append("insert into probas (nome_proba, tipo, intentos_permitidos, marca_que_conta, medida) values\n" +
         ",\n".join(f"({q('Práctica · ' + tit)},'Física',1,'Mellor intento','Puntuación')" for tit in practicas) + "\non conflict do nothing;")
L.append("create temp table ud_info (curso text, numero_ud int, titulo text, tipo text, trimestre int) on commit drop;")
L.append("insert into ud_info values\n" + ",\n".join(f"({q(c)},{n},{q(tit)},{q(tipo)},{t})" for c, n, tit, tipo, s, t, p in uds) + ";")
L.append(r"""
-- ---------- Cada sesión á súa UD ----------
-- curso de cada grupo: o curso da programación co que empeza o nome do grupo
create temp table grupo_curso on commit drop as
select distinct on (c.grupo) c.grupo, a.curso
from clases_diarias c join avaliacion a on a.codigo_centro = c.codigo_centro and c.grupo like a.curso || ' %'
order by c.grupo, length(a.curso) desc;
insert into grupo_curso select distinct grupo, '4º ESO' from clases_diarias where grupo = '4ºB';   -- grupo de proba de María

-- 1) sesións normais: o obxectivo empeza polo título da UD ("Voleibol: saque")
update clases_diarias c set curso_academico = '2026-27', curso = g.curso, numero_ud = (
    select u.numero_ud from ud_info u where u.curso = g.curso and c.obxectivo like u.titulo || ': %'
      and u.trimestre = (select numero from trimestre t where t.curso_academico = '2026-27' and c.data_hora::date between t.data_inicio and t.data_fin)
    order by length(u.titulo) desc limit 1)
from grupo_curso g where g.grupo = c.grupo and c.obxectivo not like 'Avaliación: %';
-- 2) probas físicas: no 1º trimestre, na UD de condición física; no 2º e 3º, na de seguimento
update clases_diarias c set curso_academico = '2026-27', curso = g.curso, numero_ud = (
    select u.numero_ud from ud_info u where u.curso = g.curso and u.tipo = 'Condición física'
      and u.trimestre = (select numero from trimestre t where t.curso_academico = '2026-27' and c.data_hora::date between t.data_inicio and t.data_fin)
    order by (u.titulo = 'Avaliación da condición física') desc, (u.titulo = 'Seguimento da condición física') desc, u.numero_ud limit 1)
from grupo_curso g where g.grupo = c.grupo and c.obxectivo like 'Avaliación: %' and c.obxectivo <> 'Avaliación: Exame teórico';
-- 3) o resto (exame teórico e sesións creadas a man): a UD da sesión anterior do mesmo grupo
update clases_diarias c set curso_academico = '2026-27', curso = g.curso, numero_ud = coalesce((
    select p.numero_ud from clases_diarias p where p.grupo = c.grupo and p.codigo_centro = c.codigo_centro
      and p.data_hora < c.data_hora and p.numero_ud is not null order by p.data_hora desc limit 1),
    (select u.numero_ud from ud_info u where u.curso = g.curso and u.tipo = 'Condición física' and u.trimestre = 1 order by u.numero_ud limit 1))
from grupo_curso g where g.grupo = c.grupo and c.numero_ud is null;

-- 4) a última sesión de cada UD práctica (por grupo) pasa a ser a súa proba práctica
with ultima as (
  select distinct on (c.grupo, c.numero_ud) c.grupo, c.data_hora, c.codigo_centro, u.titulo
  from clases_diarias c join ud_info u on u.curso = c.curso and u.numero_ud = c.numero_ud
  where u.tipo in ('Habilidades motrices', 'Xogos e deportes', 'Expresión corporal', 'Actividades no medio natural')
    and c.obxectivo not like 'Avaliación: %' and c.grupo <> '4ºB' and c.obxectivo <> 'sdfgs'
  order by c.grupo, c.numero_ud, c.data_hora desc)
update clases_diarias c set obxectivo = 'Avaliación: Práctica · ' || ultima.titulo, tipo_de_clase = 'Avaliación'
from ultima where c.grupo = ultima.grupo and c.data_hora = ultima.data_hora and c.codigo_centro = ultima.codigo_centro;

-- ---------- PERTENCEN A: cada proba na súa UD ----------
delete from pertencen_a;
insert into pertencen_a (nome_proba, curso_academico, curso, codigo_centro, numero_ud, peso_probas)
select distinct substr(c.obxectivo, length('Avaliación: ') + 1), c.curso_academico, c.curso, c.codigo_centro, c.numero_ud,
       case when c.obxectivo = 'Avaliación: Course Navette' then 2 else 1 end
from clases_diarias c
where c.obxectivo like 'Avaliación: %' and c.obxectivo <> 'Avaliación: Exame teórico' and c.codigo_centro = '99999999'
  and exists (select 1 from probas p where p.nome_proba = substr(c.obxectivo, length('Avaliación: ') + 1));
-- o exame teórico do trimestre avalía as UD dese trimestre
insert into pertencen_a (nome_proba, curso_academico, curso, codigo_centro, numero_ud, peso_probas)
select 'Exame teórico', '2026-27', u.curso, '99999999', u.numero_ud, 1 from ud_info u
on conflict do nothing;

-- ---------- Avaliación diaria do 1º trimestre que faltaba (do 7 ao 19 de decembro) ----------
insert into asisten_a (dni_expediente, data_hora, grupo, codigo_centro, puntualidade, roupa_axeitada_hixiene, participacion_esforzo,
                       companeirismo_xogo_limpo, coidado_material_instalacions, respecto, atencion_cumprimento_explicacions, practica)
select r.dni_expediente, c.data_hora, c.grupo, c.codigo_centro,
       (random() < 0.90)::int,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end,
       (random() < 0.90)::int, (random() < 0.90)::int,
       case when random() < 0.70 then 2 when random() < 0.83 then 1 else 0 end,
       case when random() < 0.03 then 'Lesionado/a' else 'Normal' end
from clases_diarias c
join rexistra r on r.grupo = c.grupo and r.dni_profe = '00000000T' and r.curso_academico = '2026-27'
where c.codigo_centro = '99999999' and c.data_hora >= '2026-12-07' and c.data_hora < '2026-12-20'
  and not exists (select 1 from asisten_a x where x.grupo = c.grupo and x.data_hora = c.data_hora and x.codigo_centro = c.codigo_centro)
  and not exists (select 1 from faltan_a x where x.grupo = c.grupo and x.data_hora = c.data_hora and x.codigo_centro = c.codigo_centro)
  and random() > 0.08;
insert into faltan_a (dni_expediente, data_hora, grupo, codigo_centro, tipo_de_falta)
select r.dni_expediente, c.data_hora, c.grupo, c.codigo_centro, case when random() < 0.6 then 'Xustificada' else 'Sen xustificar' end
from clases_diarias c
join rexistra r on r.grupo = c.grupo and r.dni_profe = '00000000T' and r.curso_academico = '2026-27'
where c.codigo_centro = '99999999' and c.data_hora >= '2026-12-07' and c.data_hora < '2026-12-20'
  and exists (select 1 from asisten_a x where x.grupo = c.grupo and x.data_hora = c.data_hora and x.codigo_centro = c.codigo_centro)
  and not exists (select 1 from asisten_a x where x.dni_expediente = r.dni_expediente and x.grupo = c.grupo and x.data_hora = c.data_hora and x.codigo_centro = c.codigo_centro)
on conflict do nothing;

-- ---------- Marcas das probas prácticas xa feitas no 1º trimestre (puntuación de 0 a 10) ----------
insert into realizan (dni_expediente, nome_proba, data, n_intento, marca)
select r.dni_expediente, substr(c.obxectivo, length('Avaliación: ') + 1), c.data_hora::date, 1, round((3.5 + random() * 6.5) * 2) / 2
from clases_diarias c
join rexistra r on r.grupo = c.grupo and r.dni_profe = '00000000T' and r.curso_academico = '2026-27'
where c.obxectivo like 'Avaliación: Práctica · %' and c.data_hora < '2026-12-20'
  and not exists (select 1 from faltan_a f where f.dni_expediente = r.dni_expediente and f.grupo = c.grupo and f.data_hora = c.data_hora)
on conflict do nothing;

-- ---------- AVALÍANSE → ADAPTACIÓN: só o alumnado con porcentaxes distintas ás do seu grupo ----------
create temp table normal on commit drop as
select r.grupo, a.numero, a.porcentaxe_probas_fisicas f, a.porcentaxe_probas_escritas e, a.porcentaxe_avaliacion_diaria d, count(*) n,
       row_number() over (partition by r.grupo, a.numero order by count(*) desc) o
from avalianse a join rexistra r on r.dni_expediente = a.dni_expediente and r.curso_academico = a.curso_academico and r.dni_profe = '00000000T'
group by 1, 2, 3, 4, 5;
insert into adaptacion (dni_expediente, curso_academico, curso, codigo_centro, numero_ud, porcentaxe_diaria, porcentaxe_fisicas, porcentaxe_escritas)
select a.dni_expediente, '2026-27', g.curso, '99999999', u.numero_ud, a.porcentaxe_avaliacion_diaria, a.porcentaxe_probas_fisicas, a.porcentaxe_probas_escritas
from avalianse a
join rexistra r on r.dni_expediente = a.dni_expediente and r.curso_academico = a.curso_academico and r.dni_profe = '00000000T'
join grupo_curso g on g.grupo = r.grupo
join ud_info u on u.curso = g.curso and u.trimestre = a.numero
join normal n on n.grupo = r.grupo and n.numero = a.numero and n.o = 1
where (a.porcentaxe_probas_fisicas, a.porcentaxe_probas_escritas, a.porcentaxe_avaliacion_diaria) <> (n.f, n.e, n.d)
on conflict do nothing;

commit;
""")
out = pathlib.Path(__file__).resolve().parents[1] / "datos_unidades_didacticas.sql"
out.write_text("\n".join(L) + "\n", encoding="utf-8")
print(len(uds), "UD;", len(rows), "criterios en UD;", len(practicas), "probas prácticas;", out.stat().st_size, "bytes")
for c in CURSOS: print(c, [f"{n}.{tit}(T{t},{p}%)" for cc, n, tit, tipo, s, t, p in uds if cc == c])
