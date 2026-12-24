# App de avaliación diaria de Educación Física — Grupo 30 (2º CAFD, UDC)

Traballo de María Otero Díaz, Irene e Ariadna. Responder sempre en **galego**, desde a perspectiva
de profesorado de EF (CAFD), e explicar **o porqué** de cada cambio.

## As tres conexións (un cambio ten que verse nas tres)
| Peza | Onde | Notas |
|---|---|---|
| Código | GitHub `150707ma/app_avaliaci-n_ef`, rama `main` | App nun só ficheiro: `public/index.html` |
| Despregue | Cloudflare Workers `app-avaliaci-n-ef` → https://app-avaliaci-n-ef.oterodiazmaria0.workers.dev | Desprégase só con cada push a `main` (`wrangler.jsonc`) |
| Datos | Supabase, proxecto `fzaqaocrtenfziyetsnd` (eu-west-1) | Cada cambio de táboas vai tamén en `supabase/migrations/` |

Modelo E-C para o Editor E-R do profesor: `docs/modelo-ec.json` (15 entidades + 27 correspondencias = 29 táboas; imaxe en `docs/modelo-ec.png`).

## Regras de traballo (obrigatorias)
1. **Antes de cada cambio en Supabase**: explicar que vai pasar e esperar un "si". Despois, gardar o SQL en
   `supabase/migrations/AAAAMMDDhhmmss_nome.sql`.
2. **Se cambia o modelo**: primeiro amosar o diagrama como imaxe (un só diagrama, sen liñas cruzadas),
   despois o JSON actualizado para o Editor E-R, e gardalo en `docs/modelo-ec.json`.
3. Comprobar sempre: sen atributos multivalorados, baleiros nin repetidos; obrigatoriedade e cardinalidade correctas.
4. No Editor E-R, unha chave foránea asígnase á entidade cuxo nome contén: o nome dunha entidade non pode
   estar dentro do nome dun atributo foráneo doutra (por iso "CENTRO EDUCATIVO" e non "CENTRO").
5. As ideas propias coméntanse antes de facelas.
6. Non introducir contrasinais nin crear contas: os usuarios créaos María en Supabase → Authentication.

## Como facer un cambio en directo (orde)
1. Supabase (se fai falta): avisar → "si" → aplicar migración → gardar o ficheiro da migración.
2. App: editar `public/index.html` e subir o número de versión do pé ("Versión N").
3. GitHub: `git commit` como `150707ma <150707ma@users.noreply.github.com>` e
   `git -c push.negotiate=true push origin HEAD:main`.
4. Cloudflare: esperar ~1 minuto e comprobar a URL (debe saír a versión nova e "● Conectada a Supabase").
5. Se cambiou o modelo: JSON novo para o Editor E-R.

## MODO EXPOSICIÓN (exposición de 5–10 minutos)
Se María escribe **"MODO EXPOSICIÓN"** xunto co cambio, iso xa conta como o seu "si" para todo
(tamén para Supabase). Entón:
1. Facer o cambio seguido, sen parar a preguntar, nesta orde:
   Supabase (migración + ficheiro) → `public/index.html` (subir versión) → commit e push → Cloudflare.
2. O diagrama (imaxe) e o JSON do Editor E-R fanse **ao final**, se cambiou o modelo; seguen as regras 3 e 4.
3. Respostas curtas: que cambiou en cada conexión (Supabase / GitHub / Cloudflare / app) e o número de versión.
4. Probas mínimas: comprobar a sintaxe do JavaScript e que a URL amosa a versión nova; nada de probas longas.
5. Se Supabase fai a súa propia pregunta de confirmación, avisar a María para que a conteste ao momento.

Se escribe **"prepárate para a exposición"**: clonar/actualizar o repositorio, comprobar que Supabase
responde (espertalo se está en pausa), que a URL de Cloudflare amosa a última versión e que o despregue
está ao día; responder só "Listo" e o estado das tres conexións.

## Datos de exemplo
- Profe de demostración: **Xoán Pereira Lago**, `xoan.pereira@centro.exemplo`, DNI ficticio `00000000T`,
  Centro de exemplo (`99999999`, Lugo). 10 grupos: 1º ESO A, 2º ESO A, 3º ESO A e C, 4º ESO A, B e E, 1º BAC A, B e C.
- Programación baseada nas UD do Dpto. de EF do IES Santiago Basanta Silva (Vilalba), curso 2025-26.
- Scripts: `supabase/seed.sql` (datos iniciais), `supabase/datos_mais_cursos.sql` (grupos novos), `supabase/datos_faltas.sql`
  e `supabase/datos_unidades_didacticas.sql` (UD, criterios oficiais, pesos e probas prácticas),
  `supabase/datos_ferramentas.sql` (horario, calendario 2026-27, rúbrica de voleibol e incidencias),
  `supabase/datos_evolucion.sql` (avaliación inicial de setembro na Course Navette, para ver a evolución),
  `supabase/datos_segundo_trimestre.sql` (para a exposición do 13/01/2027: 1º trimestre pechado o 21/12 en todos os grupos,
  listas de xaneiro ata o 13 ás 10:00 e caso de avisos de Teo Losada Lamas en 1º BAC B, a clase das 11:00).
- v19: trimestres pechados protexidos: pechar só garda o alumnado sen nota pechada (nunca sobrescribe), rectificación individual no detalle do alumno, aviso 🔒 ao corrixir lista, marcas ou rúbrica dun trimestre pechado.
- v18: busca rápida de alumno no inicio → ficha (#ficha: contacto, trimestre, últimas sesións, evolución nas probas, incidencias); roles para lesionados/exentos na lista segundo o tipo de UD; importar alumnado pegando a listaxe de XADE; calendario mensual do grupo en Programación; Notas → "🏃 Evolución nas probas físicas"; Curso → ⑤ copiar a programación ao curso seguinte (ou do anterior).
- XADE (v17): Notas → "📝 XADE · trimestre/final": nota enteira na orde de XADE, cualificación (ESO 1-10 con texto; BAC 0-10), regra de redondeo gardada no dispositivo (avaliacionEF.redondeo).
- Móbil e tablet (v16): lista en tarxetas no móbil (táboa desde 1000 px), gardado automático na lista, marcas e rúbrica, cola sen cobertura en localStorage (avaliacionEF.cola) que se envía soa, service worker public/sw.js (app e últimos datos sen rede; bórrase ao Saír), botóns de 44 px en pantallas táctiles, Intro pasa ao seguinte nas marcas.
- Inicio (v14): saúdo coa data e o período (trimestre ou día non lectivo), tarxeta grande da clase con progreso da UD, pastillas do día, tres cifras (clases, sen lista, avisos) e menú con iconas de cores.
- Avisos (v13): faltas sen xustificar, % de faltas, diaria baixa, baixada recente, lesión sen adaptación, roupa e hixiene, incidencias repetidas, probas sen facer, UD sen recuperar e lembrar o peche (constantes AVISO).
- Inicio (v12): "Agora tes clase" (co que está programado e a hora), menú de 4 botóns (Hoxe, Notas, Programación, Alumnado) e Configuración; a proba do día vai dentro da Clase de hoxe; Notas calcúlanse soas.
- Ferramentas (v11): Pendentes, estatísticas, programación e informe en PDF (imprimir), horario + programación automática,
  recuperacións (RECUPERAN), rúbricas (INDICADOR, ACADAN), incidencias (INCIDENCIA, IMPLICAN), rexistro propio e recuperar contrasinal.
- Seguridade: o titular engade ao profe de prácticas co seu correo (engadir_profe_ao_grupo); ninguén se liga a alumnado doutro profe.
- Avaliación LOMLOE: instrumentos (👀 observación diaria, 🏃 probas físicas/prácticas, 📝 probas escritas) → CRITERIOS de cada
  UNIDADE DIDÁCTICA (AVALÍASE CON: peso, mínimo, instrumento) → nota da UD → trimestre (peso da UD) → final (CONTÉN).
  ADAPTACIÓN só para o alumnado que a precisa nunha UD. As notas gárdanse ao pechar o trimestre (nota_trimestre, nota_final).
- Criterios: Decreto 156/2022 (ESO) e 157/2022 (1º BAC); a descrición gardada é un resumo do texto oficial.
- Todo o alumnado é inventado. Os datos son de menores: só o profesorado con sesión ve datos e cada profe só o seu alumnado (RLS por REXISTRA).
