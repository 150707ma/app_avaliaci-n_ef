-- =====================================================================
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

-- ALUMNOS novos (nº expediente, nome, apelidos, nacemento, sexo, grupo) e REXISTRA con Xoán
create temp table novos (n int, nome text, apelidos text, nac date, sexo text, grupo text) on commit drop;
insert into novos values
(3001,'Rut','Méndez Lage','2012-02-22','M','3º ESO A'),
(3002,'Sofía','Alonso Gómez','2012-08-03','M','3º ESO A'),
(3003,'Andrés','Neira García','2012-01-02','H','3º ESO A'),
(3004,'Carme','Teixeira Pazos','2012-08-18','M','3º ESO A'),
(3005,'Eva','Sobrado Pena','2012-04-17','M','3º ESO A'),
(3006,'Diego','Rivas Lamas','2012-09-19','H','3º ESO A'),
(3007,'Icía','Seoane Gómez','2012-10-02','M','3º ESO A'),
(3008,'Alejandro','Vilariño Iglesias','2012-11-26','H','3º ESO A'),
(3009,'Martín','Ferreiro Vilariño','2012-08-04','H','3º ESO A'),
(3010,'Valeria','Martínez Gómez','2012-09-12','M','3º ESO A'),
(3011,'Irene','Méndez Sánchez','2012-09-08','M','3º ESO A'),
(3012,'Teo','Fraga Arias','2012-10-15','H','3º ESO A'),
(3013,'Sergio','Losada Rey','2012-10-21','H','3º ESO A'),
(3014,'Xiana','Barreiro Losada','2012-12-09','M','3º ESO A'),
(3015,'Ana','Sanmartín Cabana','2012-03-13','M','3º ESO A'),
(3016,'Breogán','López Castiñeira','2012-12-24','H','3º ESO A'),
(3017,'Uxío','Bouzas Fraga','2012-10-13','H','3º ESO A'),
(3018,'Óscar','Gómez Lage','2012-09-13','H','3º ESO A'),
(3019,'Álex','Sanmartín Fernández','2012-05-30','H','3º ESO A'),
(3020,'Brais','Vázquez Iglesias','2012-12-01','H','3º ESO A'),
(3021,'Teo','Prieto Ferreiro','2012-04-12','H','3º ESO C'),
(3022,'Fernando','Vilariño Méndez','2012-09-11','H','3º ESO C'),
(3023,'Aarón','Tato Vázquez','2012-05-28','H','3º ESO C'),
(3024,'Xurxo','Pazos Neira','2012-12-18','H','3º ESO C'),
(3025,'Rubén','Lorenzo Sanmartín','2012-09-02','H','3º ESO C'),
(3026,'Sara','Prieto Ferreiro','2012-02-19','M','3º ESO C'),
(3027,'Emma','Iglesias Neira','2012-01-08','M','3º ESO C'),
(3028,'Uxía','Neira Martínez','2012-10-06','M','3º ESO C'),
(3029,'Ana','Fernández García','2012-03-02','M','3º ESO C'),
(3030,'Carla','Freire Tato','2012-11-21','M','3º ESO C'),
(3031,'Mateo','Rodríguez Pena','2012-12-06','H','3º ESO C'),
(3032,'Anxo','Bouzas Castro','2012-08-30','H','3º ESO C'),
(3033,'Sofía','Saavedra Méndez','2012-05-28','M','3º ESO C'),
(3034,'Emma','Tato Mosquera','2012-03-10','M','3º ESO C'),
(3035,'Sergio','Arias Lamas','2012-03-17','H','3º ESO C'),
(3036,'Candela','Rodríguez Pazos','2012-07-18','M','3º ESO C'),
(3037,'Iria','Rivas Lage','2012-06-29','M','3º ESO C'),
(3038,'Antía','Méndez Cabana','2012-06-16','M','3º ESO C'),
(3039,'Rubén','Pena López','2012-09-11','H','3º ESO C'),
(3040,'Víctor','Alonso Mosquera','2012-03-19','H','3º ESO C'),
(3041,'Irene','Alonso Carballo','2011-08-23','M','4º ESO A'),
(3042,'Sabela','Gómez Quiroga','2011-01-18','M','4º ESO A'),
(3043,'Nerea','Vázquez Lage','2011-10-06','M','4º ESO A'),
(3044,'Lía','Lage Fernández','2011-09-05','M','4º ESO A'),
(3045,'Xiana','Lage Losada','2011-04-22','M','4º ESO A'),
(3046,'Martina','Tato Lorenzo','2011-07-19','M','4º ESO A'),
(3047,'Bruno','Bouzas Arias','2011-02-10','H','4º ESO A'),
(3048,'Óscar','Lorenzo Rivas','2011-03-31','H','4º ESO A'),
(3049,'Xurxo','Prieto Arias','2011-05-28','H','4º ESO A'),
(3050,'Nicolás','Pena Losada','2011-09-04','H','4º ESO A'),
(3051,'Lois','Losada Freire','2011-02-18','H','4º ESO A'),
(3052,'Ainhoa','Rodríguez Seoane','2011-08-21','M','4º ESO A'),
(3053,'Gael','Bouzas Tato','2011-04-04','H','4º ESO A'),
(3054,'Mar','Mosquera Rivas','2011-10-15','M','4º ESO A'),
(3055,'Carme','Alonso Freire','2011-10-12','M','4º ESO A'),
(3056,'Helena','Teixeira Pérez','2011-05-18','M','4º ESO A'),
(3057,'Lucía','Fraga Pazos','2011-08-12','M','4º ESO A'),
(3058,'Lucía','Sobrado Barreiro','2011-07-02','M','4º ESO A'),
(3059,'Lucía','Méndez Pena','2011-05-22','M','4º ESO A'),
(3060,'Claudia','Pena Mosquera','2011-05-14','M','4º ESO A'),
(3061,'Hugo','Rodríguez Arias','2011-05-12','H','4º ESO B'),
(3062,'Brais','Barreiro Pazos','2011-05-01','H','4º ESO B'),
(3063,'Olalla','López Pazos','2011-12-18','M','4º ESO B'),
(3064,'Iván','Vilariño Sánchez','2011-11-17','H','4º ESO B'),
(3065,'Valeria','Pena Sánchez','2011-04-21','M','4º ESO B'),
(3066,'Bruno','Sobrado López','2011-12-18','H','4º ESO B'),
(3067,'Sergio','Sobrado Fraga','2011-07-19','H','4º ESO B'),
(3068,'Marcos','Barreiro Sanmartín','2011-01-13','H','4º ESO B'),
(3069,'David','Teixeira López','2011-06-02','H','4º ESO B'),
(3070,'Iván','Martínez Rey','2011-10-05','H','4º ESO B'),
(3071,'Xabier','Gómez Barreiro','2011-02-27','H','4º ESO B'),
(3072,'Ana','López Vázquez','2011-03-06','M','4º ESO B'),
(3073,'Miguel','Lage Souto','2011-01-15','H','4º ESO B'),
(3074,'Andrés','Couto Rivas','2011-08-01','H','4º ESO B'),
(3075,'Lucas','García Arias','2011-12-06','H','4º ESO B'),
(3076,'Xiana','Lorenzo Bouzas','2011-01-15','M','4º ESO B'),
(3077,'Diego','Iglesias Castro','2011-01-12','H','4º ESO B'),
(3078,'Sara','Bouzas Cabana','2011-08-02','M','4º ESO B'),
(3079,'Iván','Couto Castiñeira','2011-10-31','H','4º ESO B'),
(3080,'Nerea','Gómez Vázquez','2011-11-29','M','4º ESO B'),
(3081,'David','Castiñeira Losada','2011-06-12','H','4º ESO E'),
(3082,'Uxía','Castiñeira García','2011-08-29','M','4º ESO E'),
(3083,'Ainhoa','Sobrado Méndez','2011-03-19','M','4º ESO E'),
(3084,'Samuel','Castro Gómez','2011-05-22','H','4º ESO E'),
(3085,'Xabier','Ferreiro Rivas','2011-08-24','H','4º ESO E'),
(3086,'Aarón','Cabana Sobrado','2011-10-25','H','4º ESO E'),
(3087,'Xabier','Mosquera Castiñeira','2011-07-30','H','4º ESO E'),
(3088,'Eva','Rodríguez Rivas','2011-09-25','M','4º ESO E'),
(3089,'Iago','Castiñeira Lorenzo','2011-02-13','H','4º ESO E'),
(3090,'Samuel','Bouzas Fraga','2011-03-12','H','4º ESO E'),
(3091,'Antía','Bouzas Novoa','2011-12-23','M','4º ESO E'),
(3092,'Víctor','Vázquez Quiroga','2011-07-14','H','4º ESO E'),
(3093,'Celia','Pazos Seoane','2011-03-14','M','4º ESO E'),
(3094,'David','Gómez Fraga','2011-06-08','H','4º ESO E'),
(3095,'Marta','Tato Fernández','2011-03-25','M','4º ESO E'),
(3096,'Alejandro','Bouzas Teixeira','2011-07-02','H','4º ESO E'),
(3097,'Candela','Fernández Castiñeira','2011-01-05','M','4º ESO E'),
(3098,'Bruno','Rivas Bouzas','2011-03-29','H','4º ESO E'),
(3099,'Nerea','Pena Bouzas','2011-03-16','M','4º ESO E'),
(3100,'Antía','López Méndez','2011-12-08','M','4º ESO E'),
(3101,'Xulia','Varela Ferreiro','2010-06-04','M','1º BAC A'),
(3102,'Carla','Iglesias Sánchez','2010-11-09','M','1º BAC A'),
(3103,'Xiana','Pazos Pena','2010-09-06','M','1º BAC A'),
(3104,'Sabela','Lamas Fraga','2010-11-12','M','1º BAC A'),
(3105,'Lois','Rivas Cabana','2010-09-13','H','1º BAC A'),
(3106,'Daniela','Losada García','2010-07-03','M','1º BAC A'),
(3107,'Andrés','Rivas Seoane','2010-02-05','H','1º BAC A'),
(3108,'Eva','Souto Fraga','2010-12-05','M','1º BAC A'),
(3109,'Martina','Pena Sanmartín','2010-09-17','M','1º BAC A'),
(3110,'Iván','Tato Prieto','2010-07-26','H','1º BAC A'),
(3111,'Nicolás','Fernández Vilariño','2010-04-23','H','1º BAC A'),
(3112,'Marcos','Arias Martínez','2010-07-15','H','1º BAC A'),
(3113,'Alba','Neira Pérez','2010-12-03','M','1º BAC A'),
(3114,'Irene','Freire Carballo','2010-03-02','M','1º BAC A'),
(3115,'Manuel','Neira Fraga','2010-03-16','H','1º BAC A'),
(3116,'Breogán','Carballo Iglesias','2010-10-15','H','1º BAC A'),
(3117,'Sara','Teixeira Pérez','2010-08-23','M','1º BAC A'),
(3118,'Álex','Rey Gómez','2010-06-18','H','1º BAC A'),
(3119,'David','Pazos Sobrado','2010-09-11','H','1º BAC A'),
(3120,'Irene','Rivas Lage','2010-06-19','M','1º BAC A'),
(3121,'Valeria','Lorenzo Rodríguez','2010-05-17','M','1º BAC A'),
(3122,'Anxo','Carballo Martínez','2010-11-26','H','1º BAC A'),
(3123,'Uxío','Cabana Carballo','2010-01-07','H','1º BAC B'),
(3124,'Ainhoa','Castiñeira López','2010-12-05','M','1º BAC B'),
(3125,'Iván','Rey Novoa','2010-08-23','H','1º BAC B'),
(3126,'Simón','Castiñeira Ferreiro','2010-02-10','H','1º BAC B'),
(3127,'Carla','Rodríguez Pazos','2010-03-21','M','1º BAC B'),
(3128,'Breogán','Vilariño Novoa','2010-11-07','H','1º BAC B'),
(3129,'Olalla','Seoane Pérez','2010-08-02','M','1º BAC B'),
(3130,'Lucía','Rey Freire','2010-08-03','M','1º BAC B'),
(3131,'Nerea','Gómez Méndez','2010-04-29','M','1º BAC B'),
(3132,'David','Carballo Rivas','2010-06-12','H','1º BAC B'),
(3133,'Diego','Prieto Pena','2010-05-09','H','1º BAC B'),
(3134,'Eva','Couto Rey','2010-09-04','M','1º BAC B'),
(3135,'Diego','Vilariño Fernández','2010-07-08','H','1º BAC B'),
(3136,'Sergio','Quiroga Souto','2010-04-22','H','1º BAC B'),
(3137,'Emma','Varela Lage','2010-12-05','M','1º BAC B'),
(3138,'Uxío','Alonso Seoane','2010-09-18','H','1º BAC B'),
(3139,'Fernando','Pena Tato','2010-06-23','H','1º BAC B'),
(3140,'Nicolás','Varela Gómez','2010-03-31','H','1º BAC B'),
(3141,'Teo','Losada Lamas','2010-11-19','H','1º BAC B'),
(3142,'Sofía','Novoa Rey','2010-08-26','M','1º BAC B'),
(3143,'Aldara','Sanmartín Méndez','2010-09-27','M','1º BAC B'),
(3144,'Celia','Novoa Freire','2010-09-08','M','1º BAC B'),
(3145,'Daniela','Sobrado Pena','2010-07-06','M','1º BAC C'),
(3146,'Leo','Alonso Bouzas','2010-04-07','H','1º BAC C'),
(3147,'Sofía','Gómez Iglesias','2010-03-15','M','1º BAC C'),
(3148,'Helena','Barreiro Tato','2010-01-18','M','1º BAC C'),
(3149,'Óscar','Lorenzo Couto','2010-05-17','H','1º BAC C'),
(3150,'Anxo','Vilariño Mosquera','2010-04-06','H','1º BAC C'),
(3151,'Nerea','Sobrado Iglesias','2010-07-31','M','1º BAC C'),
(3152,'Leo','Rey Souto','2010-04-24','H','1º BAC C'),
(3153,'Leo','Seoane Vilariño','2010-12-15','H','1º BAC C'),
(3154,'Mateo','Pena Iglesias','2010-09-18','H','1º BAC C'),
(3155,'Naiara','Rodríguez Barreiro','2010-02-18','M','1º BAC C'),
(3156,'Andrés','Saavedra Fraga','2010-06-18','H','1º BAC C'),
(3157,'Martina','Méndez Fernández','2010-02-16','M','1º BAC C'),
(3158,'Bruno','Fernández Mosquera','2010-05-04','H','1º BAC C'),
(3159,'Eva','Novoa Ferreiro','2010-03-23','M','1º BAC C'),
(3160,'Bruno','Vilariño Ferreiro','2010-12-27','H','1º BAC C'),
(3161,'Olalla','Castiñeira Neira','2010-10-14','M','1º BAC C'),
(3162,'Pablo','Novoa Fernández','2010-03-01','H','1º BAC C'),
(3163,'Mar','Sobrado Alonso','2010-12-19','M','1º BAC C'),
(3164,'Carme','Lorenzo Novoa','2010-11-25','M','1º BAC C'),
(3165,'Xabier','Sanmartín Rey','2010-10-08','H','1º BAC C'),
(3166,'Sara','Teixeira Ferreiro','2010-07-23','M','1º BAC C');
insert into alumnos (dni_expediente, nome, apelidos, data_nacemento, correo, telefono, enderezo, sexo, codigo_centro)
select 'EXP-' || n, nome, apelidos, nac,
       translate(lower(nome), 'áéíóúñ', 'aeiouñ') || '.exp-' || n || '@alumnado.exemplo',
       '6000' || lpad((n + 1)::text, 5, '0'), 'Rúa do Exemplo ' || (n - 2999) || ', Lugo',
       case sexo when 'M' then 'Muller' else 'Home' end, '99999999'
from novos;
insert into rexistra (dni_profe, dni_expediente, curso_academico, grupo)
select '00000000T', 'EXP-' || n, '2026-27', grupo from novos;

-- AVALÍANSE: porcentaxes do IES Basanta Silva (físicas 40 · escritas 40 · actitude diaria 20), os 3 trimestres
insert into avalianse (dni_expediente, curso_academico, numero, porcentaxe_probas_fisicas, porcentaxe_probas_escritas, porcentaxe_avaliacion_diaria)
select dni_expediente, '2026-27', t, 40, 40, 20 from rexistra, generate_series(1, 3) t
where dni_profe = '00000000T' and grupo not in ('1º ESO A', '2º ESO A') on conflict do nothing;

-- CLASES DIARIAS: programación de todo o curso dos 10 grupos (as 8 sesións que xa había en 1º e 2º ESO axústanse á programación)
create temp table sesion (k int, obxectivo text, tipo text, lugar text) on commit drop;
insert into sesion values
(0,'Acondicionamento físico saudable: control da frecuencia cardíaca','Condición física','Ximnasio'),
(1,'Acondicionamento físico saudable: flexibilidade','Condición física','Ximnasio'),
(2,'Acondicionamento físico saudable: forza co propio peso','Condición física','Ximnasio'),
(3,'Acondicionamento físico saudable: quecemento xeral','Condición física','Ximnasio'),
(4,'Acondicionamento físico saudable: resistencia aeróbica','Condición física','Ximnasio'),
(5,'Acrosport: figuras en grupo','Expresión corporal','Ximnasio'),
(6,'Acrosport: figuras por parellas','Expresión corporal','Ximnasio'),
(7,'Acrosport: montaxe','Expresión corporal','Ximnasio'),
(8,'Acrosport: tríos','Expresión corporal','Ximnasio'),
(9,'Actividades no medio natural: carreira de orientación','Actividades no medio natural','Pistas exteriores'),
(10,'Actividades no medio natural: nós e cabuxería','Actividades no medio natural','Pistas exteriores'),
(11,'Actividades no medio natural: orientar o mapa','Actividades no medio natural','Pistas exteriores'),
(12,'Actividades no medio natural: plano do centro','Actividades no medio natural','Pistas exteriores'),
(13,'Avaliación da condición física: interpretar os baremos','Condición física','Ximnasio'),
(14,'Avaliación da condición física: protocolos dos tests','Condición física','Ximnasio'),
(15,'Avaliación: Course Navette','Avaliación','Pavillón'),
(16,'Avaliación: Exame teórico','Avaliación','Aula'),
(17,'Avaliación: Lanzamento de balón medicinal','Avaliación','Pistas exteriores'),
(18,'Avaliación: Salto horizontal','Avaliación','Ximnasio'),
(19,'Avaliación: Velocidade 50 m','Avaliación','Pavillón'),
(20,'Baloncesto: bote e pase','Xogos e deportes','Pavillón'),
(21,'Baloncesto: defensa','Xogos e deportes','Pavillón'),
(22,'Baloncesto: entrada','Xogos e deportes','Pavillón'),
(23,'Baloncesto: partido','Xogos e deportes','Pavillón'),
(24,'Baloncesto: tiro','Xogos e deportes','Pavillón'),
(25,'Bádminton: clear','Xogos e deportes','Pavillón'),
(26,'Bádminton: dobres','Xogos e deportes','Pavillón'),
(27,'Bádminton: dropshot','Xogos e deportes','Pavillón'),
(28,'Bádminton: empuñadura e clear','Xogos e deportes','Pavillón'),
(29,'Bádminton: partido','Xogos e deportes','Pavillón'),
(30,'Bádminton: partido individual','Xogos e deportes','Pavillón'),
(31,'Bádminton: saque','Xogos e deportes','Pavillón'),
(32,'Bádminton: smash','Xogos e deportes','Pavillón'),
(33,'Bádminton: torneo','Xogos e deportes','Pavillón'),
(34,'Bádminton: táctica','Xogos e deportes','Pavillón'),
(35,'Béisbol: bateo','Xogos e deportes','Pistas exteriores'),
(36,'Béisbol: carreira de bases','Xogos e deportes','Pistas exteriores'),
(37,'Béisbol: lanzamento','Xogos e deportes','Pistas exteriores'),
(38,'Béisbol: partido','Xogos e deportes','Pistas exteriores'),
(39,'Coido o meu corpo: alimentación saudable','Condición física','Ximnasio'),
(40,'Coido o meu corpo: flexibilidade','Condición física','Ximnasio'),
(41,'Coido o meu corpo: hixiene postural','Condición física','Ximnasio'),
(42,'Coido o meu corpo: quecemento autónomo','Condición física','Ximnasio'),
(43,'Coido o meu corpo: resistencia aeróbica','Condición física','Ximnasio'),
(44,'Condición física e saúde: alimentación','Condición física','Ximnasio'),
(45,'Condición física e saúde: autoadestramento','Condición física','Ximnasio'),
(46,'Condición física e saúde: ergonomía','Condición física','Ximnasio'),
(47,'Condición física e saúde: flexibilidade','Condición física','Ximnasio'),
(48,'Condición física e saúde: forza','Condición física','Ximnasio'),
(49,'Condición física e saúde: resistencia','Condición física','Ximnasio'),
(50,'Datchball: lanzamento e esquiva','Xogos e deportes','Pavillón'),
(51,'Datchball: partido','Xogos e deportes','Pavillón'),
(52,'Datchball: regras','Xogos e deportes','Pavillón'),
(53,'Deportes de equipo: baloncesto: bote','Xogos e deportes','Pavillón'),
(54,'Deportes de equipo: baloncesto: entrada','Xogos e deportes','Pavillón'),
(55,'Deportes de equipo: baloncesto: partido','Xogos e deportes','Pavillón'),
(56,'Deportes de equipo: baloncesto: pase','Xogos e deportes','Pavillón'),
(57,'Deportes de equipo: baloncesto: tiro','Xogos e deportes','Pavillón'),
(58,'Deportes de equipo: balonmán: bote','Xogos e deportes','Pavillón'),
(59,'Deportes de equipo: balonmán: defensa','Xogos e deportes','Pavillón'),
(60,'Deportes de equipo: balonmán: lanzamento','Xogos e deportes','Pavillón'),
(61,'Deportes de equipo: balonmán: partido','Xogos e deportes','Pavillón'),
(62,'Deportes de equipo: balonmán: pase e recepción','Xogos e deportes','Pavillón'),
(63,'Deportes de equipo: balonmán: xogo reducido','Xogos e deportes','Pavillón'),
(64,'Deportes de equipo: fútbol sala: condución','Xogos e deportes','Pavillón'),
(65,'Deportes de equipo: fútbol sala: partido','Xogos e deportes','Pavillón'),
(66,'Deportes de equipo: fútbol sala: pase','Xogos e deportes','Pavillón'),
(67,'Deportes de equipo: fútbol sala: tiro','Xogos e deportes','Pavillón'),
(68,'Deportes de equipo: fútbol sala: xogo posicional','Xogos e deportes','Pavillón'),
(69,'Descubrimos outros espazos: actividade na contorna do centro','Actividades no medio natural','Pistas exteriores'),
(70,'Expresión corporal: coreografía con figuras e música','Expresión corporal','Ximnasio'),
(71,'Expresámonos co corpo: coreografía','Expresión corporal','Ximnasio'),
(72,'Expresámonos co corpo: mimo','Expresión corporal','Ximnasio'),
(73,'Expresámonos co corpo: ritmo','Expresión corporal','Ximnasio'),
(74,'Fútbol sala: ataque organizado','Xogos e deportes','Pavillón'),
(75,'Fútbol sala: condución e pase','Xogos e deportes','Pavillón'),
(76,'Fútbol sala: defensa','Xogos e deportes','Pavillón'),
(77,'Fútbol sala: partido','Xogos e deportes','Pavillón'),
(78,'Fútbol sala: tiro','Xogos e deportes','Pavillón'),
(79,'Habilidades motrices básicas: desprazamentos','Habilidades motrices','Pavillón'),
(80,'Habilidades motrices básicas: saltos','Habilidades motrices','Pavillón'),
(81,'Habilidades motrices básicas: xiros','Habilidades motrices','Pavillón'),
(82,'Habilidades ximnásticas básicas: encadeamentos','Habilidades motrices','Ximnasio'),
(83,'Habilidades ximnásticas básicas: equilibrios','Habilidades motrices','Ximnasio'),
(84,'Habilidades ximnásticas básicas: roda lateral','Habilidades motrices','Ximnasio'),
(85,'Habilidades ximnásticas básicas: volteta adiante','Habilidades motrices','Ximnasio'),
(86,'Habilidades ximnásticas básicas: volteta atrás','Habilidades motrices','Ximnasio'),
(87,'Iniciación ao adestramento funcional: circuíto funcional','Condición física','Ximnasio'),
(88,'Iniciación ao adestramento funcional: patróns de movemento','Condición física','Ximnasio'),
(89,'Iniciámonos nun deporte novidoso: partido','Xogos e deportes','Pavillón'),
(90,'Iniciámonos nun deporte novidoso: regras e material','Xogos e deportes','Pavillón'),
(91,'Iniciámonos nun deporte novidoso: técnica básica','Xogos e deportes','Pavillón'),
(92,'Iniciámonos nun deporte novidoso: xogo reducido','Xogos e deportes','Pavillón'),
(93,'Malabares: diábolo','Habilidades motrices','Ximnasio'),
(94,'Malabares: panos','Habilidades motrices','Ximnasio'),
(95,'Malabares: pelotas','Habilidades motrices','Ximnasio'),
(96,'Métodos de adestramento: HIIT','Condición física','Ximnasio'),
(97,'Métodos de adestramento: adestramento funcional','Condición física','Ximnasio'),
(98,'Métodos de adestramento: carreira continua','Condición física','Ximnasio'),
(99,'Métodos de adestramento: circuíto','Condición física','Ximnasio'),
(100,'Métodos de adestramento: fartlek','Condición física','Ximnasio'),
(101,'Orientación no medio natural: carreira de orientación','Actividades no medio natural','Pistas exteriores'),
(102,'Orientación no medio natural: lectura do mapa','Actividades no medio natural','Pistas exteriores'),
(103,'Orientación no medio natural: saída á contorna','Actividades no medio natural','Pistas exteriores'),
(104,'Orientación no medio natural: uso do compás','Actividades no medio natural','Pistas exteriores'),
(105,'Orientación no recinto do centro: carreira de orientación','Actividades no medio natural','Pistas exteriores'),
(106,'Orientación no recinto do centro: mapa do centro','Actividades no medio natural','Pistas exteriores'),
(107,'Pilates: estabilidade','Condición física','Ximnasio'),
(108,'Pilates: respiración e centro','Condición física','Ximnasio'),
(109,'Pilates: secuencia básica','Condición física','Ximnasio'),
(110,'Planificación do adestramento: o meu plan persoal','Teoría','Aula'),
(111,'Planificación do adestramento: principios do adestramento','Teoría','Aula'),
(112,'Practicamos un deporte colectivo: partido','Xogos e deportes','Pavillón'),
(113,'Practicamos un deporte colectivo: táctica básica','Xogos e deportes','Pavillón'),
(114,'Practicamos un deporte colectivo: técnica individual','Xogos e deportes','Pavillón'),
(115,'Practicamos un deporte colectivo: xogo reducido','Xogos e deportes','Pavillón'),
(116,'Primeiros auxilios: PAS: protexer, avisar, socorrer','Teoría','Aula'),
(117,'Primeiros auxilios: RCP básica','Teoría','Aula'),
(118,'Primeiros auxilios: lesións deportivas','Teoría','Aula'),
(119,'Probamos un deporte alternativo: floorball','Xogos e deportes','Pavillón'),
(120,'Probamos un deporte alternativo: kin-ball','Xogos e deportes','Pavillón'),
(121,'Probamos un deporte alternativo: ultimate','Xogos e deportes','Pavillón'),
(122,'Rugby-cinta: avance e ensaio','Xogos e deportes','Pistas exteriores'),
(123,'Rugby-cinta: partido','Xogos e deportes','Pistas exteriores'),
(124,'Rugby-cinta: pase cara atrás','Xogos e deportes','Pistas exteriores'),
(125,'Unihockey: condución','Xogos e deportes','Pavillón'),
(126,'Unihockey: partido','Xogos e deportes','Pavillón'),
(127,'Unihockey: pase','Xogos e deportes','Pavillón'),
(128,'Unihockey: tiro','Xogos e deportes','Pavillón'),
(129,'Voleibol: antebrazo','Xogos e deportes','Pavillón'),
(130,'Voleibol: bloqueo','Xogos e deportes','Pavillón'),
(131,'Voleibol: colocación e remate','Xogos e deportes','Pavillón'),
(132,'Voleibol: partido','Xogos e deportes','Pavillón'),
(133,'Voleibol: recepción','Xogos e deportes','Pavillón'),
(134,'Voleibol: remate','Xogos e deportes','Pavillón'),
(135,'Voleibol: saque','Xogos e deportes','Pavillón'),
(136,'Voleibol: sistemas de xogo','Xogos e deportes','Pavillón'),
(137,'Voleibol: toque de dedos','Xogos e deportes','Pavillón'),
(138,'Xogamos con palas e raquetas: bádminton básico','Xogos e deportes','Pavillón'),
(139,'Xogamos con palas e raquetas: palas: dereita e revés','Xogos e deportes','Pavillón'),
(140,'Xogamos con palas e raquetas: palas: partidos','Xogos e deportes','Pavillón'),
(141,'Xogamos con palas e raquetas: palas: saque','Xogos e deportes','Pavillón'),
(142,'Xogos e deportes alternativos: indiaca','Xogos e deportes','Pavillón'),
(143,'Xogos e deportes alternativos: kin-ball','Xogos e deportes','Pavillón'),
(144,'Xogos e deportes alternativos: ultimate','Xogos e deportes','Pavillón'),
(145,'Xogos populares e tradicionais: a chave','Xogos e deportes','Pistas exteriores'),
(146,'Xogos populares e tradicionais: carreira de sacos','Xogos e deportes','Pistas exteriores'),
(147,'Xogos populares e tradicionais: os bolos','Xogos e deportes','Pistas exteriores');
-- Horario semanal de Xoán (1 = luns) e días sen clase do calendario escolar de Galicia 2026-27
create temp table horario (grupo text, dia int, hora time) on commit drop;
insert into horario values
('1º ESO A',1,'09:00'),
('1º ESO A',3,'09:00'),
('2º ESO A',2,'11:00'),
('2º ESO A',4,'11:00'),
('3º ESO A',1,'10:00'),
('3º ESO A',4,'09:00'),
('3º ESO C',2,'10:00'),
('3º ESO C',5,'12:00'),
('4º ESO A',2,'09:00'),
('4º ESO A',5,'10:00'),
('4º ESO B',3,'10:00'),
('4º ESO B',5,'09:00'),
('4º ESO E',1,'13:00'),
('4º ESO E',4,'13:00'),
('1º BAC A',1,'12:00'),
('1º BAC A',3,'12:00'),
('1º BAC A',4,'12:00'),
('1º BAC B',1,'11:00'),
('1º BAC B',3,'11:00'),
('1º BAC B',5,'11:00'),
('1º BAC C',2,'12:00'),
('1º BAC C',3,'13:00'),
('1º BAC C',4,'10:00');
create temp table festivos (d date) on commit drop;
insert into festivos values ('2026-10-12'),('2026-12-07'),('2026-12-08'),('2027-02-08'),('2027-02-09'),('2027-02-10'),('2027-03-19'),('2027-03-22'),('2027-03-23'),('2027-03-24'),('2027-03-25'),('2027-03-26'),('2027-03-27'),('2027-03-28'),('2027-03-29'),('2027-05-17');
-- Sesión de cada clase, en orde de data, por grupo (número = sesión da táboa anterior)
create temp table orde (grupo text, ks int[]) on commit drop;
insert into orde values
('1º ESO A','{3,3,4,1,2,0,79,81,18,80,19,85,85,86,15,83,84,82,62,62,58,60,16,59,63,61,94,95,93,12,12,11,17,9,15,10,64,64,66,67,67,68,16,65,145,147,146,28,18,28,27,31,19,30,26,53,53,15,56,56,54,16,57,57,55}'),
('2º ESO A','{41,41,42,42,43,43,40,40,39,39,18,139,19,139,139,139,15,141,141,141,140,140,140,140,16,138,138,138,120,120,121,121,119,73,17,73,72,15,71,114,114,113,113,115,115,16,112,20,20,22,24,18,24,21,23,19,88,88,87,90,90,15,91,91,92,16,92,89,69}'),
('3º ESO A','{45,45,46,46,49,49,48,48,47,18,47,19,44,44,137,15,137,129,129,135,135,133,133,16,131,131,132,20,20,22,22,24,21,17,21,23,15,6,6,8,5,5,7,70,16,70,25,25,27,27,18,31,29,29,19,26,106,106,105,15,105,142,142,16,143,143,144}'),
('3º ESO C','{45,45,46,46,49,49,48,48,47,18,47,19,44,44,137,15,137,129,129,135,135,133,133,16,131,131,132,132,20,20,22,22,24,21,21,17,23,6,15,6,8,5,5,7,70,70,16,25,25,27,27,18,31,31,29,19,29,26,106,106,105,15,105,142,142,16,143,143,144}'),
('4º ESO A','{45,45,46,46,49,49,48,48,47,18,47,19,44,44,137,15,137,129,129,135,135,133,131,16,131,136,136,132,25,25,27,27,32,31,31,17,29,75,15,75,78,78,76,74,74,77,16,102,102,102,104,18,104,101,101,19,103,103,125,125,125,15,127,127,128,16,128,126,126}'),
('4º ESO B','{45,45,46,46,49,49,48,48,47,18,47,19,44,44,137,15,137,129,129,135,135,133,133,16,131,131,136,136,132,25,25,27,27,32,31,31,17,29,75,15,75,78,78,76,74,74,77,16,102,102,102,104,18,104,101,101,19,103,103,125,125,125,15,127,127,128,16,128,126,126}'),
('4º ESO E','{45,45,46,46,49,49,48,48,47,18,47,19,44,44,137,15,137,129,129,135,133,133,131,16,136,136,132,25,25,27,27,32,31,17,31,29,15,75,75,78,78,76,74,74,16,77,102,102,104,104,18,101,101,103,19,103,125,125,125,15,127,127,128,16,128,126,126}'),
('1º BAC A','{98,98,98,100,100,99,99,96,96,97,97,14,14,18,14,14,19,13,13,13,111,111,15,110,137,137,129,129,135,135,133,133,134,134,16,130,130,136,136,132,132,25,25,25,27,27,32,32,31,31,17,34,34,26,15,26,33,33,108,108,108,107,107,109,109,116,16,117,118,124,124,124,124,122,122,18,122,123,123,123,37,19,37,37,35,35,36,36,36,15,38,38,52,52,52,16,50,50,50,51,51}'),
('1º BAC B','{98,98,98,100,100,99,99,96,96,97,97,14,14,18,14,14,19,13,13,13,111,111,15,110,137,137,129,129,135,135,133,133,134,134,16,130,130,136,136,132,132,25,25,25,27,27,32,32,31,31,34,17,34,26,26,15,33,33,108,108,108,107,107,109,109,116,117,16,118,124,124,124,124,122,122,18,122,123,123,123,37,19,37,37,35,35,36,36,36,15,38,38,52,52,52,16,50,50,50,51,51}'),
('1º BAC C','{98,98,98,100,100,99,99,96,96,97,97,14,14,18,14,14,19,13,13,13,111,111,15,110,137,137,137,129,129,135,135,133,133,134,16,134,130,130,136,136,132,132,25,25,25,27,27,32,32,31,31,17,34,34,26,15,26,33,33,108,108,108,107,107,109,109,116,16,117,118,124,124,124,124,122,122,18,122,122,123,123,123,19,37,37,37,35,35,35,36,36,15,36,38,38,52,52,16,52,50,50,51,51}');
create temp table prog on commit drop as
select h.grupo, d::date + h.hora as data_hora,
       row_number() over (partition by h.grupo order by d) as n
from trimestre t
cross join generate_series(t.data_inicio, t.data_fin, interval '1 day') d
join horario h on h.dia = extract(isodow from d)
where t.curso_academico = '2026-27' and d::date not in (select d from festivos);
insert into clases_diarias (data_hora, grupo, codigo_centro, obxectivo, tipo_de_clase, lugar)
select p.data_hora, p.grupo, '99999999', s.obxectivo, s.tipo, s.lugar
from prog p join orde o using (grupo) join sesion s on s.k = o.ks[p.n]
on conflict (data_hora, grupo, codigo_centro) do update set obxectivo = excluded.obxectivo, tipo_de_clase = excluded.tipo_de_clase, lugar = excluded.lugar;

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

-- REALIZAN: probas do 1º trimestre xa feitas nos grupos novos (nivel de cada alumno de 3,5 a 9,5)
with datas(grupo, nome_proba, data) as (values
  ('1º BAC A', 'Course Navette', date '2026-11-04'),
  ('1º BAC A', 'Exame teórico', date '2026-12-02'),
  ('1º BAC A', 'Salto horizontal', date '2026-10-14'),
  ('1º BAC A', 'Velocidade 50 m', date '2026-10-21'),
  ('1º BAC B', 'Course Navette', date '2026-11-04'),
  ('1º BAC B', 'Exame teórico', date '2026-12-02'),
  ('1º BAC B', 'Salto horizontal', date '2026-10-14'),
  ('1º BAC B', 'Velocidade 50 m', date '2026-10-21'),
  ('1º BAC C', 'Course Navette', date '2026-11-03'),
  ('1º BAC C', 'Exame teórico', date '2026-12-01'),
  ('1º BAC C', 'Salto horizontal', date '2026-10-13'),
  ('1º BAC C', 'Velocidade 50 m', date '2026-10-20'),
  ('3º ESO A', 'Course Navette', date '2026-11-05'),
  ('3º ESO A', 'Exame teórico', date '2026-12-03'),
  ('3º ESO A', 'Salto horizontal', date '2026-10-15'),
  ('3º ESO A', 'Velocidade 50 m', date '2026-10-22'),
  ('3º ESO C', 'Course Navette', date '2026-11-03'),
  ('3º ESO C', 'Exame teórico', date '2026-12-01'),
  ('3º ESO C', 'Salto horizontal', date '2026-10-13'),
  ('3º ESO C', 'Velocidade 50 m', date '2026-10-20'),
  ('4º ESO A', 'Course Navette', date '2026-11-03'),
  ('4º ESO A', 'Exame teórico', date '2026-12-01'),
  ('4º ESO A', 'Salto horizontal', date '2026-10-13'),
  ('4º ESO A', 'Velocidade 50 m', date '2026-10-20'),
  ('4º ESO B', 'Course Navette', date '2026-11-04'),
  ('4º ESO B', 'Exame teórico', date '2026-12-02'),
  ('4º ESO B', 'Salto horizontal', date '2026-10-14'),
  ('4º ESO B', 'Velocidade 50 m', date '2026-10-21'),
  ('4º ESO E', 'Course Navette', date '2026-11-05'),
  ('4º ESO E', 'Exame teórico', date '2026-12-03'),
  ('4º ESO E', 'Salto horizontal', date '2026-10-15'),
  ('4º ESO E', 'Velocidade 50 m', date '2026-10-22')),
nivel as (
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

with datas(grupo, data) as (values
  ('1º BAC A', date '2026-12-02'),
  ('1º BAC B', date '2026-12-02'),
  ('1º BAC C', date '2026-12-01'),
  ('3º ESO A', date '2026-12-03'),
  ('3º ESO C', date '2026-12-01'),
  ('4º ESO A', date '2026-12-01'),
  ('4º ESO B', date '2026-12-02'),
  ('4º ESO E', date '2026-12-03'))
insert into realizan (dni_expediente, nome_proba, data, n_intento, marca)
select r.dni_expediente, 'Exame teórico', d.data, 1, round((4 + random() * 6) * 2) / 2
from rexistra r join datas d on d.grupo = r.grupo where r.dni_profe = '00000000T'
on conflict do nothing;

commit;
