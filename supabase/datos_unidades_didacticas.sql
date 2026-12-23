-- =====================================================================
-- UNIDADES DIDÁCTICAS E CRITERIOS (datos de exemplo de Xoán, Centro de exemplo, 2026-27)
-- Executar despois da migración 20261223190000 e antes da 20261223191000.
-- UD: programación do Dpto. de EF do IES Santiago Basanta Silva (Vilalba), 2025-26.
-- Criterios: Decreto 156/2022 (ESO) e 157/2022 (1º BAC); a descrición é un resumo do texto oficial.
-- =====================================================================
begin;
select setseed(0.23);

insert into criterio_avaliacion (codigo, curso, obxectivo, descricion) values
('CA1.1','1º ESO','OBX1','Establecer secuencias sinxelas de actividade física orientadas á saúde a partir dunha valoración inicial.'),
('CA1.2','1º ESO','OBX1','Aplicar rutinas de activación, dosificación do esforzo, alimentación, postura e hixiene.'),
('CA1.3','1º ESO','OBX1','Adoptar medidas de prevención de lesións e recoñecer situacións de risco.'),
('CA1.4','1º ESO','OBX1','Valorar como inflúen os comportamentos sociais na saúde e na convivencia.'),
('CA1.5','1º ESO','OBX1','Explorar recursos e aplicacións dixitais para a actividade física, recoñecendo os seus riscos.'),
('CA1.6','1º ESO','OBX3','Empregar habilidades sociais e o diálogo, rexeitando estereotipos e violencia.'),
('CA2.1','1º ESO','OBX1','Adoptar medidas de prevención de lesións antes, durante e despois da actividade física.'),
('CA2.2','1º ESO','OBX1','Aplicar protocolos básicos de primeiros auxilios.'),
('CA2.3','1º ESO','OBX3','Actuar con deportividade, evitando a competitividade excesiva e valorando a ética.'),
('CA2.4','1º ESO','OBX4','Preparar e participar en xogos tradicionais e actividades artístico-expresivas.'),
('CA2.5','1º ESO','OBX5','Coñecer e aplicar as normas de seguridade individuais e colectivas.'),
('CA3.1','1º ESO','OBX1','Explorar recursos dixitais para a actividade física, recoñecendo os seus riscos.'),
('CA3.2','1º ESO','OBX2','Desenvolver proxectos motores e reconducir os procesos de traballo.'),
('CA3.3','1º ESO','OBX2','Tomar decisións en situacións de xogo e deportivas.'),
('CA3.4','1º ESO','OBX2','Empregar as habilidades motrices de forma eficiente e creativa.'),
('CA3.5','1º ESO','OBX3','Colaborar en producións motrices de grupo asumindo distintos roles.'),
('CA4.1','1º ESO','OBX3','Controlar as emocións e actuar con deportividade en distintos roles.'),
('CA4.2','1º ESO','OBX3','Empregar habilidades sociais, resolver conflitos e rexeitar a discriminación.'),
('CA4.3','1º ESO','OBX4','Analizar obxectivamente os deportes evitando estereotipos de xénero e capacidade.'),
('CA5.1','1º ESO','OBX4','Participar en xogos e deportes ligados á cultura e ao patrimonio.'),
('CA5.2','1º ESO','OBX4','Crear e representar composicións expresivas con ou sen música.'),
('CA6.1','1º ESO','OBX1','Previr lesións e recoñecer riscos na actividade física.'),
('CA6.2','1º ESO','OBX1','Recoñecer como afectan os comportamentos incívicos á saúde e á convivencia.'),
('CA6.3','1º ESO','OBX5','Practicar de forma sustentable no medio urbano e natural, consciente da pegada ecolóxica.'),
('CA6.4','1º ESO','OBX5','Aplicar as normas de seguridade na actividade no medio urbano e natural.'),
('CA1.1','2º ESO','OBX1','Organizar secuencias de actividade física a partir dunha valoración inicial.'),
('CA1.2','2º ESO','OBX1','Aplicar rutinas de activación, alimentación, postura e hixiene.'),
('CA1.3','2º ESO','OBX1','Previr lesións e recoñecer situacións de risco.'),
('CA1.4','2º ESO','OBX1','Analizar como inflúen os comportamentos sociais na saúde.'),
('CA1.5','2º ESO','OBX1','Explorar recursos dixitais para a actividade física, recoñecendo os seus riscos.'),
('CA1.6','2º ESO','OBX3','Empregar habilidades sociais e rexeitar estereotipos e violencia.'),
('CA1.7','2º ESO','OBX4','Analizar obxectivamente os deportes evitando estereotipos.'),
('CA2.1','2º ESO','OBX1','Adoptar con autonomía medidas de prevención de lesións.'),
('CA2.2','2º ESO','OBX1','Aplicar protocolos de primeiros auxilios.'),
('CA2.3','2º ESO','OBX1','Explorar recursos dixitais para a actividade física, recoñecendo os seus riscos.'),
('CA2.4','2º ESO','OBX2','Desenvolver proxectos motores con autoavaliación e coavaliación.'),
('CA2.5','2º ESO','OBX3','Actuar con deportividade e valorar a ética.'),
('CA2.6','2º ESO','OBX5','Coñecer e aplicar as normas de seguridade.'),
('CA3.1','2º ESO','OBX1','Explorar recursos dixitais para a actividade física, recoñecendo os seus riscos.'),
('CA3.2','2º ESO','OBX2','Desenvolver proxectos motores con autoavaliación e coavaliación.'),
('CA3.3','2º ESO','OBX2','Tomar decisións en situacións de xogo e deportivas.'),
('CA3.4','2º ESO','OBX2','Empregar as habilidades motrices de forma eficiente e creativa.'),
('CA3.5','2º ESO','OBX3','Colaborar en producións de grupo asumindo distintos roles.'),
('CA4.1','2º ESO','OBX3','Controlar as emocións e actuar con deportividade.'),
('CA4.2','2º ESO','OBX3','Empregar habilidades sociais e rexeitar a discriminación.'),
('CA4.3','2º ESO','OBX4','Analizar obxectivamente os deportes evitando estereotipos de xénero e capacidade.'),
('CA5.1','2º ESO','OBX4','Participar en xogos e deportes con raigame cultural.'),
('CA5.2','2º ESO','OBX4','Crear e representar composicións expresivas.'),
('CA6.1','2º ESO','OBX1','Adoptar con autonomía medidas de prevención de lesións.'),
('CA6.2','2º ESO','OBX1','Analizar como afectan os comportamentos incívicos á saúde.'),
('CA6.3','2º ESO','OBX5','Practicar de forma sustentable no medio urbano e natural.'),
('CA6.4','2º ESO','OBX5','Aplicar as normas de seguridade no medio urbano e natural.'),
('CA1.1','3º ESO','OBX1','Autorregular a actividade física segundo as necesidades individuais.'),
('CA1.2','3º ESO','OBX1','Aplicar rutinas de activación e autorregular o esforzo.'),
('CA1.3','3º ESO','OBX1','Rexeitar estereotipos corporais, de xénero e condutas de risco para a saúde.'),
('CA1.4','3º ESO','OBX1','Empregar ferramentas dixitais para a actividade física.'),
('CA2.1','3º ESO','OBX1','Aplicar protocolos específicos de primeiros auxilios.'),
('CA2.2','3º ESO','OBX1','Empregar ferramentas dixitais para a actividade física.'),
('CA2.3','3º ESO','OBX3','Asumir responsabilidades na organización de actividades.'),
('CA2.4','3º ESO','OBX5','Coñecer e aplicar as normas de seguridade.'),
('CA3.1','3º ESO','OBX1','Empregar ferramentas dixitais para a actividade física.'),
('CA3.2','3º ESO','OBX2','Desenvolver proxectos motores con autoavaliación e coavaliación.'),
('CA3.3','3º ESO','OBX2','Adaptarse a situacións motrices de alta incerteza.'),
('CA3.4','3º ESO','OBX2','Empregar as habilidades motrices de forma eficiente e creativa.'),
('CA3.5','3º ESO','OBX3','Colaborar tomando decisións de forma autónoma.'),
('CA4.1','3º ESO','OBX3','Participar con ética deportiva e perseveranza.'),
('CA4.2','3º ESO','OBX3','Empregar habilidades sociais e rexeitar a discriminación.'),
('CA4.3','3º ESO','OBX4','Afrontar os estereotipos de xénero e as condutas sexistas.'),
('CA5.1','3º ESO','OBX4','Practicar actividades rítmico-artísticas e relacionalas coa cultura.'),
('CA5.2','3º ESO','OBX4','Crear e representar composicións e compartilas.'),
('CA6.1','3º ESO','OBX1','Adoptar de forma responsable e autónoma medidas de prevención de lesións.'),
('CA6.2','3º ESO','OBX5','Practicar de forma sustentable con accións que melloren os espazos.'),
('CA6.3','3º ESO','OBX5','Asumir responsabilidades e aplicar as normas de seguridade.'),
('CA1.1','4º ESO','OBX1','Planificar e autorregular a actividade física.'),
('CA1.2','4º ESO','OBX1','Aplicar rutinas de activación, autoavaliación e dosificación do esforzo.'),
('CA1.3','4º ESO','OBX1','Rexeitar estereotipos corporais, de xénero e condutas de risco para a saúde.'),
('CA1.4','4º ESO','OBX1','Planificar e compartir a actividade física con ferramentas dixitais.'),
('CA2.1','4º ESO','OBX1','Aplicar protocolos específicos de primeiros auxilios.'),
('CA2.2','4º ESO','OBX1','Planificar e compartir a actividade física con ferramentas dixitais.'),
('CA2.3','4º ESO','OBX2','Desenvolver proxectos motores con autoavaliación e coavaliación.'),
('CA2.4','4º ESO','OBX3','Asumir responsabilidades na organización de actividades.'),
('CA2.5','4º ESO','OBX5','Coñecer e aplicar as normas de seguridade.'),
('CA3.1','4º ESO','OBX1','Planificar e compartir a actividade física con ferramentas dixitais.'),
('CA3.2','4º ESO','OBX2','Desenvolver proxectos motores con autoavaliación e coavaliación.'),
('CA3.3','4º ESO','OBX2','Adaptarse a situacións de alta incerteza e reflexionar sobre os resultados.'),
('CA3.4','4º ESO','OBX2','Empregar as habilidades motrices de forma eficiente e creativa.'),
('CA3.5','4º ESO','OBX3','Colaborar tomando decisións de forma autónoma.'),
('CA4.1','4º ESO','OBX3','Asumir responsabilidades na organización de actividades con ética deportiva.'),
('CA4.2','4º ESO','OBX3','Empregar habilidades sociais e rexeitar a discriminación.'),
('CA4.3','4º ESO','OBX4','Afrontar os estereotipos de xénero e as condutas sexistas.'),
('CA5.1','4º ESO','OBX4','Analizar a influencia social do deporte e os seus intereses económico-políticos.'),
('CA5.2','4º ESO','OBX4','Crear e representar composicións e compartilas.'),
('CA6.1','4º ESO','OBX1','Adoptar de forma responsable e autónoma medidas de prevención de lesións.'),
('CA6.2','4º ESO','OBX5','Practicar de forma sustentable e mellorar as condicións dos espazos.'),
('CA6.3','4º ESO','OBX5','Deseñar e organizar actividades aplicando as normas de seguridade.'),
('CA1.1','1º BAC','OBX1','Planificar, realizar e avaliar un programa persoal de actividade física axeitado ás propias necesidades.'),
('CA1.2','1º BAC','OBX1','Aplicar con autonomía hábitos de activación, autorregulación, alimentación, postura, relaxación e hixiene.'),
('CA1.3','1º BAC','OBX1','Valorar criticamente os estereotipos corporais e as condutas de risco con criterios científicos.'),
('CA1.4','1º BAC','OBX1','Usar aplicacións e dispositivos dixitais para xestionar a actividade física protexendo os datos persoais.'),
('CA2.1','1º BAC','OBX1','Aplicar medidas de prevención de lesións e de primeiros auxilios seguindo as normas de seguridade.'),
('CA2.2','1º BAC','OBX2','Desenvolver proxectos motores individuais ou cooperativos resolvendo imprevistos con eficacia e creatividade.'),
('CA2.3','1º BAC','OBX3','Colaborar en proxectos e producións motrices con iniciativa e de forma coordinada.'),
('CA3.1','1º BAC','OBX2','Desenvolver proxectos motores e xestionar situacións imprevistas.'),
('CA3.2','1º BAC','OBX2','Resolver situacións de oposición, cooperación e cooperación-oposición adaptando as estratexias.'),
('CA3.3','1º BAC','OBX2','Analizar os factores clave dos xestos técnicos, identificar erros comúns e propoñer melloras.'),
('CA3.4','1º BAC','OBX3','Colaborar con iniciativa e coordinación para resolver imprevistos nos proxectos.'),
('CA4.1','1º BAC','OBX3','Organizar e practicar actividades motrices variadas con interese, esforzo, liderado e empatía.'),
('CA4.2','1º BAC','OBX3','Relacionarse co resto de participantes, resolver conflitos dialogando e rexeitar a discriminación e a violencia.'),
('CA4.3','1º BAC','OBX4','Comprender a influencia cultural e social das prácticas motrices e rexeitar o contrario á igualdade.'),
('CA5.1','1º BAC','OBX3','Organizar e practicar actividades motrices variadas valorando as súas saídas profesionais.'),
('CA5.2','1º BAC','OBX4','Comprender a influencia cultural e social das principais prácticas motrices.'),
('CA5.3','1º BAC','OBX4','Crear e representar composicións corporais individuais ou en grupo, con ou sen música.'),
('CA6.1','1º BAC','OBX5','Promover e practicar actividades sustentables no medio urbano e natural, minimizando o impacto.'),
('CA6.2','1º BAC','OBX5','Practicar e organizar actividades no medio natural e urbano aplicando as normas de seguridade.')
on conflict do nothing;
insert into unidade_didactica (curso_academico, curso, codigo_centro, numero_ud, titulo, sesions, trimestre, peso_ud) values
('2026-27','1º ESO','99999999',1,'Acondicionamento físico saudable',10,1,26),
('2026-27','1º ESO','99999999',2,'Habilidades motrices básicas',6,1,15),
('2026-27','1º ESO','99999999',3,'Habilidades ximnásticas básicas',10,1,26),
('2026-27','1º ESO','99999999',4,'Deportes de equipo: balonmán',13,1,33),
('2026-27','1º ESO','99999999',5,'Seguimento da condición física',2,2,6),
('2026-27','1º ESO','99999999',6,'Malabares',6,2,19),
('2026-27','1º ESO','99999999',7,'Actividades no medio natural',10,2,32),
('2026-27','1º ESO','99999999',8,'Deportes de equipo: fútbol sala',13,2,43),
('2026-27','1º ESO','99999999',9,'Seguimento da condición física',3,3,9),
('2026-27','1º ESO','99999999',10,'Xogos populares e tradicionais',6,3,18),
('2026-27','1º ESO','99999999',11,'Bádminton',10,3,30),
('2026-27','1º ESO','99999999',12,'Deportes de equipo: baloncesto',14,3,43),
('2026-27','2º ESO','99999999',1,'Coido o meu corpo',11,1,41),
('2026-27','2º ESO','99999999',2,'Xogamos con palas e raquetas',16,1,59),
('2026-27','2º ESO','99999999',3,'Seguimento da condición física',2,2,6),
('2026-27','2º ESO','99999999',4,'Probamos un deporte alternativo',11,2,31),
('2026-27','2º ESO','99999999',5,'Expresámonos co corpo',9,2,25),
('2026-27','2º ESO','99999999',6,'Practicamos un deporte colectivo',14,2,38),
('2026-27','2º ESO','99999999',7,'Seguimento da condición física',3,3,8),
('2026-27','2º ESO','99999999',8,'Baloncesto',13,3,34),
('2026-27','2º ESO','99999999',9,'Iniciación ao adestramento funcional',5,3,13),
('2026-27','2º ESO','99999999',10,'Iniciámonos nun deporte novidoso',13,3,34),
('2026-27','2º ESO','99999999',11,'Descubrimos outros espazos',4,3,11),
('2026-27','3º ESO','99999999',1,'Condición física e saúde',13,1,50),
('2026-27','3º ESO','99999999',2,'Voleibol',13,1,50),
('2026-27','3º ESO','99999999',3,'Seguimento da condición física',2,2,9),
('2026-27','3º ESO','99999999',4,'Baloncesto',10,2,45),
('2026-27','3º ESO','99999999',5,'Acrosport',7,2,32),
('2026-27','3º ESO','99999999',6,'Expresión corporal',3,2,14),
('2026-27','3º ESO','99999999',7,'Seguimento da condición física',3,3,13),
('2026-27','3º ESO','99999999',8,'Bádminton',10,3,43),
('2026-27','3º ESO','99999999',9,'Orientación no recinto do centro',5,3,22),
('2026-27','3º ESO','99999999',10,'Xogos e deportes alternativos',5,3,22),
('2026-27','4º ESO','99999999',1,'Condición física e saúde',15,1,50),
('2026-27','4º ESO','99999999',2,'Voleibol',15,1,50),
('2026-27','4º ESO','99999999',3,'Seguimento da condición física',2,2,9),
('2026-27','4º ESO','99999999',4,'Bádminton',10,2,45),
('2026-27','4º ESO','99999999',5,'Fútbol sala',10,2,46),
('2026-27','4º ESO','99999999',6,'Seguimento da condición física',3,3,13),
('2026-27','4º ESO','99999999',7,'Orientación no medio natural',10,3,43),
('2026-27','4º ESO','99999999',8,'Unihockey',10,3,44),
('2026-27','1º BAC','99999999',1,'Métodos de adestramento',15,1,30),
('2026-27','1º BAC','99999999',2,'Avaliación da condición física',9,1,18),
('2026-27','1º BAC','99999999',3,'Planificación do adestramento',4,1,8),
('2026-27','1º BAC','99999999',4,'Voleibol',22,1,44),
('2026-27','1º BAC','99999999',5,'Seguimento da condición física',2,2,6),
('2026-27','1º BAC','99999999',6,'Bádminton',18,2,55),
('2026-27','1º BAC','99999999',7,'Pilates',9,2,27),
('2026-27','1º BAC','99999999',8,'Primeiros auxilios',4,2,12),
('2026-27','1º BAC','99999999',9,'Seguimento da condición física',3,3,11),
('2026-27','1º BAC','99999999',10,'Rugby-cinta',9,3,33),
('2026-27','1º BAC','99999999',11,'Béisbol',9,3,33),
('2026-27','1º BAC','99999999',12,'Datchball',6,3,23);
insert into avaliase_con (curso_academico, curso, codigo_centro, numero_ud, codigo_criterio, peso, minimo_consecucion, instrumento) values
('2026-27','1º ESO','99999999',1,'CA1.1',50,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','1º ESO','99999999',1,'CA1.2',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',1,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º ESO','99999999',2,'CA3.4',50,'Realizar as habilidades traballadas de forma coordinada e segura.','Proba física'),
('2026-27','1º ESO','99999999',2,'CA3.5',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',2,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º ESO','99999999',3,'CA3.4',50,'Realizar as habilidades traballadas de forma coordinada e segura.','Proba física'),
('2026-27','1º ESO','99999999',3,'CA3.5',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',3,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º ESO','99999999',4,'CA3.4',50,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','1º ESO','99999999',4,'CA4.1',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',4,'CA4.3',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º ESO','99999999',5,'CA1.1',50,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','1º ESO','99999999',5,'CA1.2',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',5,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º ESO','99999999',6,'CA3.4',50,'Realizar as habilidades traballadas de forma coordinada e segura.','Proba física'),
('2026-27','1º ESO','99999999',6,'CA3.5',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',6,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º ESO','99999999',7,'CA6.3',50,'Completar un percorrido de orientación sinxelo con seguridade.','Proba física'),
('2026-27','1º ESO','99999999',7,'CA6.4',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',7,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º ESO','99999999',8,'CA3.4',50,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','1º ESO','99999999',8,'CA4.1',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',8,'CA4.3',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º ESO','99999999',9,'CA1.1',50,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','1º ESO','99999999',9,'CA1.2',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',9,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º ESO','99999999',10,'CA5.1',50,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','1º ESO','99999999',10,'CA2.3',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',10,'CA4.3',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º ESO','99999999',11,'CA3.4',50,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','1º ESO','99999999',11,'CA4.1',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',11,'CA4.3',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º ESO','99999999',12,'CA3.4',50,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','1º ESO','99999999',12,'CA4.1',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º ESO','99999999',12,'CA4.3',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','2º ESO','99999999',1,'CA1.1',50,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','2º ESO','99999999',1,'CA1.2',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','2º ESO','99999999',1,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','2º ESO','99999999',2,'CA3.4',50,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','2º ESO','99999999',2,'CA4.1',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','2º ESO','99999999',2,'CA1.7',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','2º ESO','99999999',3,'CA1.1',50,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','2º ESO','99999999',3,'CA1.2',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','2º ESO','99999999',3,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','2º ESO','99999999',4,'CA3.4',50,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','2º ESO','99999999',4,'CA4.1',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','2º ESO','99999999',4,'CA1.7',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','2º ESO','99999999',5,'CA5.2',50,'Representar en grupo unha composición sinxela coordinada coa música.','Proba física'),
('2026-27','2º ESO','99999999',5,'CA3.5',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','2º ESO','99999999',5,'CA4.3',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','2º ESO','99999999',6,'CA3.4',50,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','2º ESO','99999999',6,'CA4.1',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','2º ESO','99999999',6,'CA1.7',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','2º ESO','99999999',7,'CA1.1',50,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','2º ESO','99999999',7,'CA1.2',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','2º ESO','99999999',7,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','2º ESO','99999999',8,'CA3.4',50,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','2º ESO','99999999',8,'CA4.1',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','2º ESO','99999999',8,'CA1.7',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','2º ESO','99999999',9,'CA1.1',50,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','2º ESO','99999999',9,'CA1.2',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','2º ESO','99999999',9,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','2º ESO','99999999',10,'CA3.4',50,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','2º ESO','99999999',10,'CA4.1',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','2º ESO','99999999',10,'CA1.7',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','2º ESO','99999999',11,'CA6.3',50,'Completar un percorrido de orientación sinxelo con seguridade.','Proba física'),
('2026-27','2º ESO','99999999',11,'CA6.4',30,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','2º ESO','99999999',11,'CA2.1',20,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','3º ESO','99999999',1,'CA1.1',40,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','3º ESO','99999999',1,'CA1.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','3º ESO','99999999',1,'CA6.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','3º ESO','99999999',2,'CA3.4',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','3º ESO','99999999',2,'CA4.1',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','3º ESO','99999999',2,'CA4.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','3º ESO','99999999',3,'CA1.1',40,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','3º ESO','99999999',3,'CA1.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','3º ESO','99999999',3,'CA6.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','3º ESO','99999999',4,'CA3.4',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','3º ESO','99999999',4,'CA4.1',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','3º ESO','99999999',4,'CA4.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','3º ESO','99999999',5,'CA5.2',40,'Representar en grupo unha composición sinxela coordinada coa música.','Proba física'),
('2026-27','3º ESO','99999999',5,'CA3.5',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','3º ESO','99999999',5,'CA5.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','3º ESO','99999999',6,'CA5.2',40,'Representar en grupo unha composición sinxela coordinada coa música.','Proba física'),
('2026-27','3º ESO','99999999',6,'CA3.5',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','3º ESO','99999999',6,'CA5.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','3º ESO','99999999',7,'CA1.1',40,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','3º ESO','99999999',7,'CA1.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','3º ESO','99999999',7,'CA6.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','3º ESO','99999999',8,'CA3.4',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','3º ESO','99999999',8,'CA4.1',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','3º ESO','99999999',8,'CA4.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','3º ESO','99999999',9,'CA6.2',40,'Completar un percorrido de orientación sinxelo con seguridade.','Proba física'),
('2026-27','3º ESO','99999999',9,'CA6.3',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','3º ESO','99999999',9,'CA6.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','3º ESO','99999999',10,'CA3.4',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','3º ESO','99999999',10,'CA4.1',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','3º ESO','99999999',10,'CA4.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','4º ESO','99999999',1,'CA1.1',40,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','4º ESO','99999999',1,'CA1.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','4º ESO','99999999',1,'CA6.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','4º ESO','99999999',2,'CA3.4',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','4º ESO','99999999',2,'CA4.1',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','4º ESO','99999999',2,'CA5.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','4º ESO','99999999',3,'CA1.1',40,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','4º ESO','99999999',3,'CA1.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','4º ESO','99999999',3,'CA6.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','4º ESO','99999999',4,'CA3.4',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','4º ESO','99999999',4,'CA4.1',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','4º ESO','99999999',4,'CA5.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','4º ESO','99999999',5,'CA3.4',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','4º ESO','99999999',5,'CA4.1',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','4º ESO','99999999',5,'CA5.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','4º ESO','99999999',6,'CA1.1',40,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','4º ESO','99999999',6,'CA1.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','4º ESO','99999999',6,'CA6.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','4º ESO','99999999',7,'CA6.2',40,'Completar un percorrido de orientación sinxelo con seguridade.','Proba física'),
('2026-27','4º ESO','99999999',7,'CA6.3',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','4º ESO','99999999',7,'CA6.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','4º ESO','99999999',8,'CA3.4',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','4º ESO','99999999',8,'CA4.1',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','4º ESO','99999999',8,'CA5.1',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',1,'CA1.1',40,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','1º BAC','99999999',1,'CA1.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',1,'CA1.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',2,'CA1.1',40,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','1º BAC','99999999',2,'CA1.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',2,'CA1.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',3,'CA1.1',60,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',3,'CA1.2',40,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',4,'CA3.2',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','1º BAC','99999999',4,'CA4.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',4,'CA3.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',5,'CA1.1',40,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','1º BAC','99999999',5,'CA1.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',5,'CA1.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',6,'CA3.2',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','1º BAC','99999999',6,'CA4.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',6,'CA3.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',7,'CA1.1',40,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','1º BAC','99999999',7,'CA1.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',7,'CA1.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',8,'CA2.1',60,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',8,'CA4.2',40,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',9,'CA1.1',40,'Realizar as probas de condición física e coñecer o seu nivel en relación cos baremos.','Proba física'),
('2026-27','1º BAC','99999999',9,'CA1.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',9,'CA1.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',10,'CA3.2',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','1º BAC','99999999',10,'CA4.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',10,'CA3.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',11,'CA3.2',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','1º BAC','99999999',11,'CA4.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',11,'CA3.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita'),
('2026-27','1º BAC','99999999',12,'CA3.2',40,'Executar os elementos técnicos e tácticos básicos da unidade en situación de xogo.','Proba física'),
('2026-27','1º BAC','99999999',12,'CA4.2',20,'Participar de forma activa, respectuosa e segura na maioría das sesións da unidade.','Observación diaria'),
('2026-27','1º BAC','99999999',12,'CA3.3',40,'Acadar polo menos un 5 na proba escrita sobre os contidos da unidade.','Proba escrita');
-- Probas prácticas: o profe puntúa de 0 a 10 a execución na última sesión de cada UD (sen baremo)
insert into probas (nome_proba, tipo, intentos_permitidos, marca_que_conta, medida) values
('Práctica · Acrosport','Física',1,'Mellor intento','Puntuación'),
('Práctica · Actividades no medio natural','Física',1,'Mellor intento','Puntuación'),
('Práctica · Baloncesto','Física',1,'Mellor intento','Puntuación'),
('Práctica · Bádminton','Física',1,'Mellor intento','Puntuación'),
('Práctica · Béisbol','Física',1,'Mellor intento','Puntuación'),
('Práctica · Datchball','Física',1,'Mellor intento','Puntuación'),
('Práctica · Deportes de equipo: baloncesto','Física',1,'Mellor intento','Puntuación'),
('Práctica · Deportes de equipo: balonmán','Física',1,'Mellor intento','Puntuación'),
('Práctica · Deportes de equipo: fútbol sala','Física',1,'Mellor intento','Puntuación'),
('Práctica · Descubrimos outros espazos','Física',1,'Mellor intento','Puntuación'),
('Práctica · Expresión corporal','Física',1,'Mellor intento','Puntuación'),
('Práctica · Expresámonos co corpo','Física',1,'Mellor intento','Puntuación'),
('Práctica · Fútbol sala','Física',1,'Mellor intento','Puntuación'),
('Práctica · Habilidades motrices básicas','Física',1,'Mellor intento','Puntuación'),
('Práctica · Habilidades ximnásticas básicas','Física',1,'Mellor intento','Puntuación'),
('Práctica · Iniciámonos nun deporte novidoso','Física',1,'Mellor intento','Puntuación'),
('Práctica · Malabares','Física',1,'Mellor intento','Puntuación'),
('Práctica · Orientación no medio natural','Física',1,'Mellor intento','Puntuación'),
('Práctica · Orientación no recinto do centro','Física',1,'Mellor intento','Puntuación'),
('Práctica · Practicamos un deporte colectivo','Física',1,'Mellor intento','Puntuación'),
('Práctica · Probamos un deporte alternativo','Física',1,'Mellor intento','Puntuación'),
('Práctica · Rugby-cinta','Física',1,'Mellor intento','Puntuación'),
('Práctica · Unihockey','Física',1,'Mellor intento','Puntuación'),
('Práctica · Voleibol','Física',1,'Mellor intento','Puntuación'),
('Práctica · Xogamos con palas e raquetas','Física',1,'Mellor intento','Puntuación'),
('Práctica · Xogos e deportes alternativos','Física',1,'Mellor intento','Puntuación'),
('Práctica · Xogos populares e tradicionais','Física',1,'Mellor intento','Puntuación')
on conflict do nothing;
create temp table ud_info (curso text, numero_ud int, titulo text, tipo text, trimestre int) on commit drop;
insert into ud_info values
('1º ESO',1,'Acondicionamento físico saudable','Condición física',1),
('1º ESO',2,'Habilidades motrices básicas','Habilidades motrices',1),
('1º ESO',3,'Habilidades ximnásticas básicas','Habilidades motrices',1),
('1º ESO',4,'Deportes de equipo: balonmán','Xogos e deportes',1),
('1º ESO',5,'Seguimento da condición física','Condición física',2),
('1º ESO',6,'Malabares','Habilidades motrices',2),
('1º ESO',7,'Actividades no medio natural','Actividades no medio natural',2),
('1º ESO',8,'Deportes de equipo: fútbol sala','Xogos e deportes',2),
('1º ESO',9,'Seguimento da condición física','Condición física',3),
('1º ESO',10,'Xogos populares e tradicionais','Xogos e deportes',3),
('1º ESO',11,'Bádminton','Xogos e deportes',3),
('1º ESO',12,'Deportes de equipo: baloncesto','Xogos e deportes',3),
('2º ESO',1,'Coido o meu corpo','Condición física',1),
('2º ESO',2,'Xogamos con palas e raquetas','Xogos e deportes',1),
('2º ESO',3,'Seguimento da condición física','Condición física',2),
('2º ESO',4,'Probamos un deporte alternativo','Xogos e deportes',2),
('2º ESO',5,'Expresámonos co corpo','Expresión corporal',2),
('2º ESO',6,'Practicamos un deporte colectivo','Xogos e deportes',2),
('2º ESO',7,'Seguimento da condición física','Condición física',3),
('2º ESO',8,'Baloncesto','Xogos e deportes',3),
('2º ESO',9,'Iniciación ao adestramento funcional','Condición física',3),
('2º ESO',10,'Iniciámonos nun deporte novidoso','Xogos e deportes',3),
('2º ESO',11,'Descubrimos outros espazos','Actividades no medio natural',3),
('3º ESO',1,'Condición física e saúde','Condición física',1),
('3º ESO',2,'Voleibol','Xogos e deportes',1),
('3º ESO',3,'Seguimento da condición física','Condición física',2),
('3º ESO',4,'Baloncesto','Xogos e deportes',2),
('3º ESO',5,'Acrosport','Expresión corporal',2),
('3º ESO',6,'Expresión corporal','Expresión corporal',2),
('3º ESO',7,'Seguimento da condición física','Condición física',3),
('3º ESO',8,'Bádminton','Xogos e deportes',3),
('3º ESO',9,'Orientación no recinto do centro','Actividades no medio natural',3),
('3º ESO',10,'Xogos e deportes alternativos','Xogos e deportes',3),
('4º ESO',1,'Condición física e saúde','Condición física',1),
('4º ESO',2,'Voleibol','Xogos e deportes',1),
('4º ESO',3,'Seguimento da condición física','Condición física',2),
('4º ESO',4,'Bádminton','Xogos e deportes',2),
('4º ESO',5,'Fútbol sala','Xogos e deportes',2),
('4º ESO',6,'Seguimento da condición física','Condición física',3),
('4º ESO',7,'Orientación no medio natural','Actividades no medio natural',3),
('4º ESO',8,'Unihockey','Xogos e deportes',3),
('1º BAC',1,'Métodos de adestramento','Condición física',1),
('1º BAC',2,'Avaliación da condición física','Condición física',1),
('1º BAC',3,'Planificación do adestramento','Teoría',1),
('1º BAC',4,'Voleibol','Xogos e deportes',1),
('1º BAC',5,'Seguimento da condición física','Condición física',2),
('1º BAC',6,'Bádminton','Xogos e deportes',2),
('1º BAC',7,'Pilates','Condición física',2),
('1º BAC',8,'Primeiros auxilios','Teoría',2),
('1º BAC',9,'Seguimento da condición física','Condición física',3),
('1º BAC',10,'Rugby-cinta','Xogos e deportes',3),
('1º BAC',11,'Béisbol','Xogos e deportes',3),
('1º BAC',12,'Datchball','Xogos e deportes',3);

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

