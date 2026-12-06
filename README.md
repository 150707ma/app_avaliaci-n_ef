# app_avaliaci-n_ef
App de avaliación diaria de educación física

## Estrutura

- `public/`: a app (o que Cloudflare publica na URL).
- `wrangler.jsonc`: configuración de Cloudflare (que carpeta publicar).
- `supabase/migrations/`: as táboas da base de datos e as súas regras. Cada cambio é un ficheiro novo aquí.
- `supabase/seed.sql`: datos de exemplo inventados (25 alumnos/as, 1 profe, 5 probas) para a presentación.
- `docs/modelo-ec.json`: modelo Entidade-Correspondencia da app (formato do Editor E-R). Cada cambio no modelo actualízase aquí no mesmo cambio que as táboas e o código.

## Acceso

Só o profesorado con usuario pode entrar (inicio de sesión de Supabase). Sen sesión non se ve ningún dato do alumnado.
