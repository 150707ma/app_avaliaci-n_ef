# app_avaliaci-n_ef
App de avaliación diaria de educación física

## Estrutura

- `public/`: a app (o que Cloudflare publica na URL).
- `wrangler.jsonc`: configuración de Cloudflare (que carpeta publicar).
- `supabase/migrations/`: as táboas da base de datos. Cada cambio no modelo é un ficheiro novo aquí.
- `docs/modelo-ec.json`: modelo Entidade-Correspondencia da app (formato do Editor E-R). Cada cambio no modelo actualízase aquí no mesmo cambio que as táboas e o código.
