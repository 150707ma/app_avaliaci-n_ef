# App de avaliación diaria de Educación Física — Grupo 30 (2º CAFD, UDC)

Traballo de María Otero Díaz, Irene e Ariadna. Responder sempre en **galego**, desde a perspectiva
de profesorado de EF (CAFD), e explicar **o porqué** de cada cambio.

## As tres conexións (un cambio ten que verse nas tres)
| Peza | Onde | Notas |
|---|---|---|
| Código | GitHub `150707ma/app_avaliaci-n_ef`, rama `main` | App nun só ficheiro: `public/index.html` |
| Despregue | Cloudflare Workers `app-avaliaci-n-ef` → https://app-avaliaci-n-ef.oterodiazmaria0.workers.dev | Desprégase só con cada push a `main` (`wrangler.jsonc`) |
| Datos | Supabase, proxecto `fzaqaocrtenfziyetsnd` (eu-west-1) | Cada cambio de táboas vai tamén en `supabase/migrations/` |

Modelo E-C para o Editor E-R do profesor: `docs/modelo-ec.json` (17 táboas; imaxe en `docs/modelo-ec.png`).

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

## Datos de exemplo
- Profe de demostración: **Xoán Pereira Lago**, `xoan.pereira@centro.exemplo`, DNI ficticio `00000000T`,
  Centro de exemplo (`99999999`, Lugo). 10 grupos: 1º ESO A, 2º ESO A, 3º ESO A e C, 4º ESO A, B e E, 1º BAC A, B e C.
- Programación baseada nas UD do Dpto. de EF do IES Santiago Basanta Silva (Vilalba), curso 2025-26.
- Scripts: `supabase/seed.sql` (datos iniciais) e `supabase/datos_mais_cursos.sql` (grupos novos).
- Todo o alumnado é inventado. Os datos son de menores: só o profesorado con sesión ve datos e cada profe só o seu alumnado (RLS por REXISTRA).
