# BLACK CENTER - Cloudflare Pages
- Upload `public/index.html` and `functions/api/[[path]].js` with their folders preserved.
- Create a Cloudflare D1 database and execute `schema.sql`.
- Add D1 binding named `DB`.
- Add secrets `BARBER_PIN` and `SESSION_SECRET` in Pages settings.
- `SESSION_SECRET` should be a long random secret.
- This is a starter version: customer registration and barber dashboard are shared through D1.
